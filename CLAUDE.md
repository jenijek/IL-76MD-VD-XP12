# Ил-76МД-ВД (XP12) — архитектура SASL3

Руководство для будущих сессий. Описывает фактическое состояние проекта
после миграции на SASL3 по образцу **AN-24RV-CE от LincolnCFCruz**.
Движок примера: SASL 3.22.5; здесь: **SASL 3.2.7** (плагин `il76luas`).

## 1. Что это

Проект самолёта Ил-76МД-ВД для X-Plane 12. Устанавливается в
`X-Plane 12/Aircraft/`. Основной лётный вариант — `ilyushin_il-76_VD.acf`
(есть отдельный `ilyushin_il-76_MD.acf`, он здесь **не трогается**).

## 2. Главные правила (не нарушать)

- **Один плагин.** Логику и приборы исполняет только `il76luas` (SASL 3.2.7).
  Старый SASL2-плагин `plugins/sasl/64/*.xpl` **отключён** (переименован в
  `*.xpl.off`), чтобы не было двойного рендера. Чтобы откатить миграцию —
  вернуть `.off` → `.xpl` и убрать `modules/systems`+`modules/components` из
  путей поиска.
- **Датарефы — контракт.** Имя датарефа не переименовывать; у вычисляемого
  датарефа один владелец (логический модуль). Приборы только читают.
- **Поведение сохраняется.** Рефакторинг — это перенос/группировка файлов,
  а не переписывание логики. Любая структурная правка проверяется статически
  (см. §7) до коммита.
- **Без слепых рантайм-трюков.** Механизмы, которые нельзя проверить без
  X-Plane (напр. `_C.include` на 3.2.7), не внедряются вслепую — см. §6.

## 3. Структура

```
IL-76_MD_VD_v1.39_xp12/
  ilyushin_il-76_VD.acf        основная лётная модель (двигатели/аэродинамика)
  ilyushin_il-76_MD.acf        отдельный вариант, НЕ трогать
  avionics.lua                 декларативная панель (объявление приборов)
  Custom Avionics/             библиотека приборов (SASL2-стиль) + PNG/шрифты
    ip44/  var75k/             приборы в своих подпапках
  modules/
    main.lua                   точка входа SASL3: настройки, хелперы (inline),
                               датарефы, пути поиска, таблица components, drawAll
    components/                SASL2-совместимая библиотека типов компонентов
                               (texture, needle, digitstape, clickable, switch,
                               rotary, lamp, frame, tape, text …) + ассеты
    systems/<система>/         логика и индикаторы по системам (таксономия Ан-24)
    core/                      зарезервировано под вынос хелперов (см. README, §6)
    fonts/ images/ sounds/     ресурсы (resource search path)
  plugins/
    il76luas/                  SASL 3.2.7 — исполняет всё
    sasl/64/*.xpl.off          СТАРЫЙ SASL2 — отключён
```

### Системы (`modules/systems/`)

`aero` (cd_thrust_tables, fuse_cd_logic) · `airdata` (ppd) ·
`autopilot` (ap_mechanic, pitch_damper, sau_1t_logic) ·
`cargo` (cargo_loader, cargo_panel) · `debug` (time) ·
`electrical` (il76_akb_1..4, il76_200v_pu, il76_27v_l/r/pu, bustery) ·
`flight_ctrls` (flaps_controls, flight_controls, nose_steer_smooth,
stabilizer_logic) · `fuel` (fuel_pumps) · `lights` (lighting) ·
`navigation` (dmeI_pu, dmeII_pu, dmei_ind, dmeii_ind, kurs_mp_pu_1/2).

Приборы «Custom Avionics» (achs_1, ark1/2(+_set), com_1/2, dme, ip43/44,
obs1, sph51, var75k, vbe_altimeter, vd_10, vvi, il76* …) пока остаются в
`Custom Avionics/` как самодостаточная библиотека гейджей и подключены через
пути поиска. Их постепенный перенос в `systems/` (напр. в `flight_instr`,
`navigation`) — задача следующей фазы.

## 4. Как это работает в рантайме

`main.lua` при загрузке: задаёт размер/режим рендера → объявляет хелперы
(инлайн) → объявляет датарефы → регистрирует пути поиска `.lua` и ресурсов →
строит таблицу `components` → `drawAll(components)` каждый кадр.

Компонент в таблице пишется как `имя { position = {...} }`. SASL резолвит
`имя` в файл `имя.lua` по путям поиска (`addSearchPath`). Изображения и
шрифты грузятся по имени (`loadImage("x.png")`, `loadFont("y.ttf")`) и
резолвятся по ресурсным путям (`addSearchResourcesPath`). Поэтому
`Custom Avionics/`, `modules/fonts`, `modules/images` оставлены в ресурсных
путях — ассеты находятся независимо от того, где лежит `.lua`.

## 5. Библиотека компонентов (`modules/components/`)

Ключевой факт миграции: `il76luas` предоставляет «голые» функции рисования
(`drawTexture`, `drawText`, `loadImage`, `drawRotatedTexture`,
`getTextureSize`, `drawFrame`, `drawTexturePart`, `drawArc`) как настоящие
глобальные функции; `sasl.gl.*` — их алиасы. Значит SASL2-компоненты рисуют
напрямую. Не хватало только **типов компонентов** — их и добавили в
`modules/components/` (скопированы из SASL2-библиотеки, `togglePanelButton`
исключён как неиспользуемый).

## 6. Отложено (требует проверки в X-Plane)

- **Вынос хелперов в `core/`.** Ан-24 подключает `core/glbl_func.lua` через
  `include "glbl_func.lua"`. На 3.2.7 на верхнем уровне main.lua доступность
  `_C.include(...)` не проверяема без симулятора, а порядок
  `include`/`addSearchPath` критичен. Поэтому хелперы оставлены **инлайн в
  main.lua** (гарантированно работает). Детали — `modules/core/README.md`.
- **Перенос приборов Custom Avionics в `systems/`** (см. §3).
- Возможное обновление до бинарника SASL **3.22.5** от Ан-24.

## 7. Проверка перед коммитом

Любая структурная правка проверяется статически (без X-Plane):

1. **Резолвинг:** каждое имя из таблицы `components` в `main.lua`
   резолвится в ровно один `.lua` по путям поиска (регистронезависимо —
   так грузит симулятор на Win/Mac).
2. **Синтаксис:** все `.lua` под `modules/` и `Custom Avionics/` проходят
   разбор `liblua5.4` (`luaL_loadfilex`).

Текущее состояние: 50 компонентов — OK, 88 `.lua` — OK.

## 8. Двигатели

Лётная модель `ilyushin_il-76_VD.acf`:
- `_engn/0..3/_thrust_max_limit` = `2.6455E4` → Д-30КП (12000 кгс),
  `3.0865E4` → ПС-90А-76 (14000 кгс).
- `acf/_bypass_ratio` = `2.36` (Д-30КП) / `4.60` (ПС-90).

Сейчас в main — **Д-30КП**. Патч ПС-90А-76 подготовлен отдельно
(`PATCH_PS90_*`), применяется/откатывается независимо от SASL-рефакторинга.
Механизация (RLE) не менялась.
