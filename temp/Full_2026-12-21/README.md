# Ил-76МД и Ил-76ВД ПС-90 • X-Plane 12 • 21 декабря 2026 г.

Полная тестовая сборка SASL3. Включает базовую комплектацию от 14 декабря и исправления от 20 декабря для оверхеда, Курс-МП, навигации и освещения кабин. Обновление от 20 декабря отдельно ставить не нужно. Сохранён штатный AviTab. Экспериментальный планшет и его скрипты не включены.

## Установка

Скачайте части с .001 по .075 из этой папки. Размер объединённого ZIP — 520 625 971 байт. Контрольные суммы — [SHA256.txt](./SHA256.txt).

1. Закройте X-Plane. Сохраните прежний самолёт отдельно. Для загрузки с GitHub скачайте все части .zip.001 и далее одной даты в один каталог, откройте .001 через 7-Zip. Если получен цельный ZIP, откройте его напрямую.
2. Извлеките папку IL-76_PS90_SASL3_Full_2026-12-21 целиком в X-Plane 12/Aircraft/. Не объединяйте её со старой установкой.
3. Проверьте путь Aircraft/IL-76_PS90_SASL3_Full_2026-12-21/ilyushin_il-76_MD.acf. Файл ВД находится рядом. Выберите нужную модификацию в X-Plane.
4. На стоянке проверьте запуск SASL, оба радио, навигационные приборы, зоны клика, оверхед и свет штурмана днём и ночью. При сбое сохраните Log.txt и журнал SASL. Для отката уберите новую папку и вернитесь к предыдущей.

Сборка проверялась вне X-Plane. Модификация ВД требует отдельной проверки освещения. Модель предназначена только для симулятора.

## Состав

Основа и две части обновления взяты из ветки temp, d0d325de6890cb52fee038dea316102c1e0b7858. Прежние инструкции в Documentation сохранены для истории. Вложенные резервные ZIP из DOC и sounds вынесены в отдельный архив IL76_Backups_2026-12-21.zip. На GitHub оба файла по-прежнему находятся в исходной сборке от 14 декабря. Для запуска они не нужны.

## Ссылки на текстуры

- objects/fuselage_1_l.obj — fuselage_1_l_NML.png → fuselage_1_l_nml.png
- objects/fuselage_1_r.obj — fuselage_1_r_NML.png → fuselage_1_r_nml.png
- objects/fuselage_2_l.obj — fuselage_2_l_NML.png → fuselage_2_l_nml.png
- objects/fuselage_2_r.obj — fuselage_2_r_NML.png → fuselage_2_r_nml.png
- objects/gear.obj — снята ссылка на отсутствующую карту нормалей gear_NML.png. Сохранена gear.png.
- objects/interior.obj — interior_LIT.png → interior_lit.png
- objects/lit.obj — valve.dds → valve.png
- objects/lit.obj — valve_LIT.dds → valve_LIT.png
- objects/panel14.obj — Electrik.dds → Electrik.png
- objects/panel14.obj — Electrik_LIT.dds → Electrik_LIT.png
- objects/panel5.obj — S41.dds → S41.png
- objects/panel6.obj — 597.dds → 597.png
- objects/panel9.obj — 598.dds → 598.png
- objects/wing_l.obj — wing_l_NML.png → wing_l_nml.png
