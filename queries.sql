-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

-- if u wanna config your database manually run those commands below after you delete moomins.db file

-- run "sqlite3 moomins.db"
-- run .read schema.sql
-- run .read commands.sql to import all data you can look this file to see how to it fills the database

--these are commands u can use to query this database and also gain some knowledge of basic sqlite3 features


-- BASIC SELECT FEATURES

SELECT * FROM  "characters";
SELECT * FROM "locations";
SELECT * FROM "residents_of_the_location";
SELECT * FROM "quotes";
SELECT * FROM "books";

-- A bit harder queries for characters table

SELECT "name" as "NAME", "description" as "INFO" FROM "characters" LIMIT 5;
SELECT COUNT("id") as "COUNT OF CHARACTERS" FROM "characters";
SELECT "name" as "Alphabetic name order" FROM "characters" ORDER BY "name" ASC;
SELECT "name" as "Alphabetic name order" FROM "characters" ORDER BY "name" DESC;
SELECT "id" FROM "characters" WHERE "name" LIKE 'Moo%';
SELECT "id" FROM "characters" WHERE "name" = 'Toffle';
SELECT "id" FROM "characters" WHERE "name" LIKE 'S%';

-- A bit harder queries for locations table

SELECT "name" FROM "locations" WHERE "id" IN (SELECT "location_id" FROM "residents_of_the_location" WHERE "associated_characters_id" IN (SELECT "id" FROM "characters" WHERE "name" LIKE "Moo%"));








