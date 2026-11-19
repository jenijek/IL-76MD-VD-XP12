const {
  Document, Packer, Paragraph, TextRun, HeadingLevel, AlignmentType,
  Table, TableRow, TableCell, WidthType, BorderStyle, ShadingType,
  PageBreak, TableOfContents, PositionalTab, PositionalTabAlignment,
  PositionalTabLeader, LevelFormat, Header, Footer, PageNumber
} = require('docx');
const fs = require('fs');

// ---- Цветовая палитра ----
const NAVY = "1F3864";
const STEEL = "2E5496";
const ACCENT = "C55A11";
const LIGHT = "D9E2F3";
const GREEN = "548235";
const AMBER = "BF8F00";
const GREY = "808080";

// ---- Хелперы ----
const H1 = (ru, en) => new Paragraph({
  heading: HeadingLevel.HEADING_1,
  spacing: { before: 320, after: 140 },
  children: [
    new TextRun({ text: ru, bold: true, color: NAVY, size: 30 }),
    new TextRun({ text: "   /   ", color: GREY, size: 24 }),
    new TextRun({ text: en, bold: true, color: STEEL, size: 26, italics: true }),
  ],
});

const H2 = (ru, en) => new Paragraph({
  heading: HeadingLevel.HEADING_2,
  spacing: { before: 220, after: 100 },
  children: [
    new TextRun({ text: ru, bold: true, color: STEEL, size: 25 }),
    new TextRun({ text: "  /  ", color: GREY, size: 20 }),
    new TextRun({ text: en, bold: true, color: STEEL, size: 22, italics: true }),
  ],
});

// Двуязычный абзац: русский, затем английский курсивом серым
const BI = (ru, en) => new Paragraph({
  spacing: { after: 120 },
  children: [
    new TextRun({ text: ru, size: 21 }),
    ...(en ? [
      new TextRun({ text: "  ", size: 21 }),
      new TextRun({ text: en, size: 20, italics: true, color: "595959" }),
    ] : []),
  ],
});

const P = (text, opts = {}) => new Paragraph({
  spacing: { after: 100 },
  children: [new TextRun({ text, size: 21, ...opts })],
});

// Пункт списка двуязычный
const LI = (ru, en, color) => new Paragraph({
  bullet: { level: 0 },
  spacing: { after: 60 },
  children: [
    ...(color ? [new TextRun({ text: "■ ", color, size: 18 })] : []),
    new TextRun({ text: ru, size: 21 }),
    new TextRun({ text: "  —  ", color: GREY, size: 20 }),
    new TextRun({ text: en, size: 20, italics: true, color: "595959" }),
  ],
});

// ---- Таблица статуса систем ----
function statusRow(system_ru, system_en, status_ru, status_en, color) {
  const cell = (children, w, shading) => new TableCell({
    width: { size: w, type: WidthType.DXA },
    margins: { top: 60, bottom: 60, left: 100, right: 100 },
    shading: shading ? { type: ShadingType.CLEAR, fill: shading } : undefined,
    children,
  });
  return new TableRow({
    children: [
      cell([
        new Paragraph({ children: [new TextRun({ text: system_ru, size: 19, bold: true })] }),
        new Paragraph({ children: [new TextRun({ text: system_en, size: 17, italics: true, color: "595959" })] }),
      ], 3600),
      cell([
        new Paragraph({ children: [new TextRun({ text: "● ", color }), new TextRun({ text: status_ru, size: 19 })] }),
        new Paragraph({ children: [new TextRun({ text: status_en, size: 17, italics: true, color: "595959" })] }),
      ], 5400),
    ],
  });
}

function headerRow(a_ru, a_en, b_ru, b_en) {
  const cell = (ru, en, w) => new TableCell({
    width: { size: w, type: WidthType.DXA },
    margins: { top: 80, bottom: 80, left: 100, right: 100 },
    shading: { type: ShadingType.CLEAR, fill: NAVY },
    children: [
      new Paragraph({ children: [new TextRun({ text: ru, bold: true, color: "FFFFFF", size: 20 })] }),
      new Paragraph({ children: [new TextRun({ text: en, bold: true, color: LIGHT, size: 17, italics: true })] }),
    ],
  });
  return new TableRow({ tableHeader: true, children: [cell(a_ru, a_en, 3600), cell(b_ru, b_en, 5400)] });
}

const divider = () => new Paragraph({
  spacing: { before: 60, after: 120 },
  border: { bottom: { color: LIGHT, space: 1, style: BorderStyle.SINGLE, size: 12 } },
  children: [],
});

// ============ СБОРКА ДОКУМЕНТА ============
const children = [];

// ---- Титульная страница ----
children.push(
  new Paragraph({ spacing: { before: 1400 }, children: [] }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 80 },
    children: [new TextRun({ text: "ИЛ-76 МД ВД", bold: true, color: NAVY, size: 72 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 200 },
    children: [new TextRun({ text: "версия 1.39  ·  X-Plane 11 / 12", color: STEEL, size: 30 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    border: { top: { color: ACCENT, space: 6, style: BorderStyle.SINGLE, size: 18 },
              bottom: { color: ACCENT, space: 6, style: BorderStyle.SINGLE, size: 18 } },
    spacing: { before: 120, after: 120 },
    children: [
      new TextRun({ text: "РУКОВОДСТВО ПОЛЬЗОВАТЕЛЯ", bold: true, color: ACCENT, size: 32 }),
    ],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 600 },
    children: [new TextRun({ text: "USER MANUAL & STATUS GUIDE", bold: true, color: STEEL, size: 24, italics: true })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 60 },
    children: [new TextRun({ text: "Тяжёлый военно-транспортный самолёт", color: "595959", size: 22 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 600 },
    children: [new TextRun({ text: "Heavy military transport aircraft", color: GREY, size: 20, italics: true })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    children: [new TextRun({ text: "Документ для пилотов  ·  Pilot's guide", color: "595959", size: 20 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 40 },
    children: [new TextRun({ text: "Обновлено / Updated: 25.07.2026", color: GREY, size: 18 })],
  }),
  new Paragraph({ children: [new PageBreak()] }),
);

// ---- Оглавление ----
children.push(
  new Paragraph({
    spacing: { after: 160 },
    children: [
      new TextRun({ text: "Содержание", bold: true, color: NAVY, size: 30 }),
      new TextRun({ text: "  /  Contents", bold: true, color: STEEL, size: 24, italics: true }),
    ],
  }),
  new TableOfContents("Содержание", { hyperlink: true, headingStyleRange: "1-2" }),
  new Paragraph({
    spacing: { before: 120 },
    children: [new TextRun({
      text: "(Чтобы номера страниц появились: правый клик по оглавлению → «Обновить поле». / To populate page numbers: right-click the table → \"Update field\".)",
      size: 16, italics: true, color: GREY,
    })],
  }),
  new Paragraph({ children: [new PageBreak()] }),
);

// ==== 1. О самолёте ====
children.push(H1("1. О самолёте", "About the aircraft"));
children.push(BI(
  "Это подробная модель тяжёлого транспортного самолёта Ил-76 для авиасимулятора X-Plane. Основной упор в разработке сделан на реалистичную работу автопилота (САУ-1Т-2Б), систему стабилизатора и триммирования, механизацию крыла и приборное оборудование кабины.",
  "This is a detailed model of the Il-76 heavy transport aircraft for the X-Plane flight simulator. Development focuses on a realistic autopilot (SAU-1T-2B), stabilizer and trim system, wing high-lift devices, and cockpit instrumentation."
));
children.push(BI(
  "Логика самолёта работает на движке SASL (скрипты на языке Lua). Модель совместима с X-Plane 11 и X-Plane 12, включая последнюю версию 12.4.3.",
  "The aircraft logic runs on the SASL engine (Lua scripts). The model is compatible with X-Plane 11 and X-Plane 12, including the latest 12.4.3."
));

children.push(H2("Основные характеристики", "Key specifications"));
children.push(LI("Масса пустого — около 88,5 тонн", "Empty weight ≈ 88.5 t"));
children.push(LI("Максимальная масса — около 195 тонн", "Maximum weight ≈ 195 t"));
children.push(LI("Четыре двигателя Д-30КП-2", "Four D-30KP-2 engines"));
children.push(LI("Средняя аэродинамическая хорда (САХ) — 6,436 м", "Mean aerodynamic chord (MAC) = 6.436 m"));
children.push(LI("Эксплуатационный диапазон центровок — 20…40 % САХ", "Operational CG range 20–40 % MAC"));

// ==== 2. Что реализовано ====
children.push(H1("2. Что реализовано", "What is implemented"));

children.push(H2("Автопилот САУ-1Т-2Б", "SAU-1T-2B autopilot"));
children.push(BI(
  "Реализован полный набор режимов работы автопилота с раздельными вычислительными каналами «Основной» и «Дублирующий».",
  "A full set of autopilot modes is implemented, with independent \"Main\" and \"Backup\" computing channels."
));
children.push(LI("Вертикальные режимы: удержание барометрической высоты, выдерживание скорости и числа М через тангаж, глиссада",
  "Vertical modes: barometric altitude hold, speed and Mach hold via pitch, glideslope"));
children.push(LI("Горизонтальные режимы: удержание курса, заход по курсовому маяку (ЛОК), полёт по маршруту",
  "Lateral modes: heading hold, localizer capture, route/GPS tracking"));
children.push(LI("Компенсация потери высоты в разворотах",
  "Altitude-loss compensation in turns"));
children.push(LI("Плавное («бесударное») включение и отключение — без рывков штурвала",
  "Smooth (bump-free) engage/disengage — no control column jolts"));
children.push(LI("Демпфер тангажа (SAS), гасящий раскачку даже при выключенном автопилоте",
  "Pitch damper (SAS) that suppresses oscillations even with the autopilot off"));

children.push(H2("Стабилизатор и триммирование", "Stabilizer and trim"));
children.push(BI(
  "Вся логика перекладки стабилизатора и триммирования руля высоты объединена в единую надёжную систему. Приоритет управления: автомат перекладки → ручной ввод пилота → автопилот.",
  "All stabilizer and elevator-trim logic is unified into one reliable system. Control priority: auto-trim unit → manual pilot input → autopilot."
));

children.push(H2("Приборное оборудование кабины", "Cockpit instrumentation"));
children.push(BI(
  "Прибор ИП-43 (указатели положения стабилизатора, руля высоты и спойлеров) полностью откалиброван по механическим упорам. Показания указателей соответствуют реальному физическому положению органов управления.",
  "The IP-43 instrument (stabilizer, elevator and spoiler position indicators) is fully calibrated against the mechanical stops. Indications match the real physical position of the control surfaces."
));

children.push(H2("Прочие системы", "Other systems"));
children.push(LI("Электросистема (генераторы, ВСУ, выпрямительные устройства, аккумуляторы)",
  "Electrical system (generators, APU, rectifiers, batteries)"));
children.push(LI("Топливная система и насосы", "Fuel system and pumps"));
children.push(LI("Механизация крыла по РЛЭ: закрылки 0/15/30/43°, предкрылки до 25° (выдвижные), тормозные щитки 40°",
  "Wing high-lift devices per FCOM: flaps 0/15/30/43°, slats up to 25° (extending), speedbrakes 40°"));
children.push(LI("Автоматический выпуск спойлеров при касании ВПП (гасители подъёмной силы)",
  "Automatic spoiler deployment on touchdown (lift dumpers)"));
children.push(LI("Загрузчик груза: всплывающая панель, до 48 т в центральную точку, показ веса и центровки",
  "Cargo loader: pop-up panel, up to 48 t at the central station, weight and CG readout"));
children.push(LI("Плавное руление носовой стойкой", "Smooth nosewheel steering"));
children.push(LI("Освещение кабины и внешнее освещение", "Cockpit and exterior lighting"));

children.push(H2("Силовая установка Д-30КП", "D-30KP powerplant"));
children.push(BI(
  "Четыре двухконтурных турбореактивных двигателя Д-30КП настроены по паспортным данным и дроссельной характеристике из РЛЭ.",
  "Four D-30KP turbofan engines are tuned to manufacturer data and the throttle characteristic from the FCOM."
));
children.push(LI("Взлётная тяга 12 000 кгс на двигатель, степень двухконтурности 2,36",
  "Takeoff thrust 12,000 kgf per engine, bypass ratio 2.36"));
children.push(LI("Режимы по оборотам ВД: малый газ 60 %, номинал 93 %, взлётный 97,5 %",
  "HP-spool regimes: idle 60 %, nominal 93 %, takeoff 97.5 %"));
children.push(LI("Тяговооружённость при максимальном весе ≈ 0,25 (как у реального Ил-76)",
  "Thrust-to-weight at max weight ≈ 0.25 (matching the real Il-76)"));

// ==== 3. Производительность ====
children.push(H1("3. Производительность", "Performance"));
children.push(BI(
  "Аэродинамика и сопротивление откалиброваны по контрольным полётам: на эшелоне 10 000 м самолёт выходит на крейсерскую скорость около 800–850 км/ч (число М ≈ 0,77) в соответствии с РЛЭ. Практический потолок около 12 000 м.",
  "Aerodynamics and drag are calibrated against reference flights: at FL330 the aircraft reaches a cruise speed of about 800–850 km/h (Mach ≈ 0.77) per the FCOM. Service ceiling about 12,000 m."
));
children.push(BI(
  "Скрипты самолёта тщательно оптимизированы. Нагрузка на процессор от логики самолёта составляет около 0,06 % времени кадра — то есть практически не влияет на частоту кадров симулятора.",
  "The aircraft scripts are carefully optimized. CPU load from the aircraft logic is about 0.06 % of the frame time — practically no impact on simulator frame rate."
));

// ==== 4. Стадия разработки ====
children.push(H1("4. Стадия разработки", "Development status"));
children.push(BI(
  "Ниже — честная сводка по состоянию основных систем на текущий момент.",
  "Below is an honest summary of the current state of the main systems."
));

const statusTable = new Table({
  columnWidths: [3600, 5400],
  width: { size: 9000, type: WidthType.DXA },
  borders: {
    top: { style: BorderStyle.SINGLE, size: 4, color: STEEL },
    bottom: { style: BorderStyle.SINGLE, size: 4, color: STEEL },
    left: { style: BorderStyle.SINGLE, size: 4, color: STEEL },
    right: { style: BorderStyle.SINGLE, size: 4, color: STEEL },
    insideHorizontal: { style: BorderStyle.SINGLE, size: 2, color: LIGHT },
    insideVertical: { style: BorderStyle.SINGLE, size: 2, color: LIGHT },
  },
  rows: [
    headerRow("Система", "System", "Состояние", "Status"),
    statusRow("Автопилот САУ-1Т-2Б", "SAU-1T-2B autopilot", "Работает, отлажен в полётах", "Working, flight-tested", GREEN),
    statusRow("Стабилизатор и триммер", "Stabilizer and trim", "Работает, объединён и стабилен", "Working, unified and stable", GREEN),
    statusRow("Прибор ИП-43", "IP-43 instrument", "Откалиброван по упорам", "Calibrated to the stops", GREEN),
    statusRow("Электро- и топливная системы", "Electrical & fuel systems", "Работают", "Working", GREEN),
    statusRow("Механизация крыла", "Wing high-lift devices", "Работает", "Working", GREEN),
    statusRow("Совместимость с X-Plane 12.4.3", "X-Plane 12.4.3 compatibility", "Проверена, устаревшие датарефы обновлены", "Verified, deprecated datarefs updated", GREEN),
    statusRow("Центровка от загрузки", "Load-dependent CG", "Готово (загрузчик груза)", "Done (cargo loader)", GREEN),
    statusRow("Силовая установка Д-30КП", "D-30KP powerplant", "Готово (по РЛЭ)", "Done (per FCOM)", GREEN),
    statusRow("Механизация крыла", "Wing high-lift devices", "Готово (по РЛЭ)", "Done (per FCOM)", GREEN),
    statusRow("Автовыпуск спойлеров", "Auto spoiler deployment", "Готово", "Done", GREEN),
    statusRow("Калибровка сопротивления", "Drag calibration", "Готово (по замерам)", "Done (flight-tested)", GREEN),
    statusRow("Радиокомпас АРК", "ARK radio compass", "Восстанавливается", "Under restoration", AMBER),
    statusRow("Уход на второй круг (TOGA)", "Go-around (TOGA)", "Не реализован", "Not yet implemented", GREY),
  ],
});
children.push(statusTable);
children.push(new Paragraph({ spacing: { after: 80 }, children: [] }));
children.push(new Paragraph({
  spacing: { after: 80 },
  children: [
    new TextRun({ text: "● ", color: GREEN }), new TextRun({ text: "готово   ", size: 18, color: "595959" }),
    new TextRun({ text: "● ", color: AMBER }), new TextRun({ text: "в работе   ", size: 18, color: "595959" }),
    new TextRun({ text: "● ", color: GREY }), new TextRun({ text: "запланировано", size: 18, color: "595959" }),
    new TextRun({ text: "     /     ", color: GREY, size: 16 }),
    new TextRun({ text: "● done   ● in progress   ● planned", size: 16, italics: true, color: GREY }),
  ],
}));

// ==== 5. Рекомендации по полёту ====
children.push(new Paragraph({ children: [new PageBreak()] }));
children.push(H1("5. Рекомендации по полёту", "Flight recommendations"));

children.push(H2("Включение автопилота", "Engaging the autopilot"));
children.push(BI(
  "Как и на реальном Ил-76, автопилот подхватывает то положение самолёта, в котором он находится в момент включения. Он НЕ выравнивает самолёт автоматически.",
  "As on the real Il-76, the autopilot captures the aircraft's attitude at the moment of engagement. It does NOT level the aircraft for you."
));
children.push(BI(
  "Поэтому включайте автопилот только в установившемся горизонтальном полёте: крылья без крена, тангаж стабилен, вертикальная скорость близка к нулю. Если включить автопилот в развороте или на наборе, он честно продолжит этот манёвр.",
  "Therefore engage the autopilot only in steady level flight: wings level, pitch stable, vertical speed near zero. If you engage it in a turn or climb, it will faithfully continue that manoeuvre."
));

children.push(H2("Указатель стабилизатора", "Stabilizer indicator"));
children.push(BI(
  "Прибор СТАБ показывает реальный угол установки стабилизатора. В крейсерском полёте его положение зависит от центровки: чем задняя центровка, тем больше отклонение стабилизатора на кабрирование.",
  "The STAB indicator shows the real stabilizer setting. In cruise its position depends on the centre of gravity: the further aft the CG, the greater the nose-up stabilizer deflection."
));

children.push(H2("Загрузка и центровка", "Loading and CG"));
children.push(BI(
  "Соблюдайте эксплуатационный диапазон центровок 20–40 % САХ. Полёт с центровкой вне этого диапазона ухудшает управляемость — как и на настоящем самолёте. Груз задаётся через всплывающую панель загрузчика (до 48 т), она же показывает итоговый вес и центровку.",
  "Keep the CG within the operational range of 20–40 % MAC. Flying outside this range degrades handling — just as on the real aircraft. Cargo is set via the pop-up loader panel (up to 48 t), which also shows the resulting weight and CG."
));

children.push(H2("Механизация на взлёте и посадке", "High-lift devices for takeoff and landing"));
children.push(LI("Взлёт с бетонной ВПП: закрылки 30°, предкрылки 14° (независимо от веса)",
  "Takeoff from a paved runway: flaps 30°, slats 14° (regardless of weight)"));
children.push(LI("Взлёт с грунта при весе более 120 т: закрылки 43°, предкрылки 25°",
  "Takeoff from an unpaved runway above 120 t: flaps 43°, slats 25°"));
children.push(LI("Посадка: закрылки 43°, предкрылки 25°",
  "Landing: flaps 43°, slats 25°"));
children.push(LI("Взлёт с полностью убранной механизацией запрещён (скорость отрыва превысила бы предел прочности пневматиков)",
  "Takeoff with fully retracted high-lift devices is prohibited (liftoff speed would exceed tyre limits)"));
children.push(LI("После касания спойлеры (гасители подъёмной силы) выпускаются автоматически",
  "After touchdown the spoilers (lift dumpers) deploy automatically"));

// ==== 6. Известные ограничения ====
children.push(H1("6. Известные ограничения", "Known limitations"));
children.push(BI(
  "Эти пункты находятся в разработке. Они не мешают нормальному полёту, но их полезно знать.",
  "These items are under development. They do not prevent normal flight, but are useful to be aware of."
));
children.push(LI(
  "Радиокомпас АРК восстанавливается — часть его индикации может быть неактивна",
  "The ARK radio compass is under restoration — some of its indications may be inactive", AMBER));
children.push(LI(
  "Режим ухода на второй круг (TOGA) пока не реализован",
  "Go-around (TOGA) mode is not yet implemented", GREY));

// ==== 7. Требования и совместимость ====
children.push(H1("7. Требования и совместимость", "Requirements and compatibility"));
children.push(LI("X-Plane 11 или X-Plane 12 (проверено на 12.4.3)", "X-Plane 11 or X-Plane 12 (verified on 12.4.3)"));
children.push(LI("Плагин SASL входит в комплект самолёта (версия 3.22.5)", "The SASL plugin ships with the aircraft (version 3.22.5)"));
children.push(LI("Для сценарных объектов и телетрапов — openSAM (вместо устаревшего SAM)", "For scenery objects and jetways — openSAM (instead of the deprecated SAM)"));

children.push(divider());
children.push(new Paragraph({
  alignment: AlignmentType.CENTER,
  spacing: { before: 200 },
  children: [
    new TextRun({ text: "Приятных полётов на Ил-76!", bold: true, color: NAVY, size: 24 }),
  ],
}));
children.push(new Paragraph({
  alignment: AlignmentType.CENTER,
  children: [
    new TextRun({ text: "Enjoy your flights on the Il-76!", bold: true, color: STEEL, size: 22, italics: true }),
  ],
}));

// ============ ДОКУМЕНТ ============
const doc = new Document({
  creator: "Il-76 Project",
  title: "Ил-76 МД ВД — Руководство пользователя / User Manual",
  styles: {
    default: {
      document: { run: { font: "Calibri", size: 21 } },
    },
    paragraphStyles: [
      { id: "Heading1", name: "Heading 1", basedOn: "Normal", next: "Normal", quickFormat: true,
        run: { size: 30, bold: true, color: NAVY }, paragraph: { spacing: { before: 320, after: 140 } } },
      { id: "Heading2", name: "Heading 2", basedOn: "Normal", next: "Normal", quickFormat: true,
        run: { size: 25, bold: true, color: STEEL }, paragraph: { spacing: { before: 220, after: 100 } } },
    ],
  },
  sections: [{
    properties: { page: { size: { width: 12240, height: 15840 } } },
    headers: {
      default: new Header({ children: [new Paragraph({
        alignment: AlignmentType.RIGHT,
        border: { bottom: { color: LIGHT, space: 4, style: BorderStyle.SINGLE, size: 6 } },
        children: [new TextRun({ text: "Ил-76 МД ВД v1.39  ·  Руководство пользователя / User Manual", size: 16, color: GREY })],
      })] }),
    },
    footers: {
      default: new Footer({ children: [new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [
          new TextRun({ text: "", size: 16, color: GREY }),
          new TextRun({ children: [PageNumber.CURRENT], size: 16, color: GREY }),
        ],
      })] }),
    },
    children,
  }],
});

Packer.toBuffer(doc).then((buf) => {
  fs.writeFileSync("/home/claude/project/IL-76_Manual_RU_EN.docx", buf);
  console.log("written", buf.length, "bytes");
});
