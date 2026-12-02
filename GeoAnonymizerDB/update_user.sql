/* Указываем кодировку клиента UTF8 для корректного сохранения кириллицы */
SET NAMES UTF8;

/* Подключаемся к уже созданной базе данных от имени администратора СУБД */
CONNECT 'localhost:C:\GeoAnonymizer-main\GeoAnonymizerDB\GEOANONYMIZER.FDB'
    USER 'SYSDBA' PASSWORD '8013';

/* Меняем ФИО у учётной записи admin (при необходимости можно поменять и LOGIN) */
UPDATE USERS
SET FULL_NAME = 'Тищенко Анатолий Дмитриевич'
/* , LOGIN = 'новый_логин' */
WHERE LOGIN = 'admin';

/* Фиксируем изменения в базе данных */
COMMIT;