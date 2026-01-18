-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

-- character table describe all characters in books it has three columns (id,name,description) where is primary key that is used to connect to other tables

CREATE TABLE "characters" (
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "description" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- location table

CREATE TABLE "locations" (
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "description" TEXT NOT NULL,
    PRIMARY KEY("id")
);


-- residents_of_the_location table

CREATE TABLE "residents_of_the_location" (
    "associated_characters_id" INTEGER,
    "location_id" INTEGER,
    FOREIGN KEY("associated_characters_id") REFERENCES "characters"("id") ON DELETE CASCADE,
    FOREIGN KEY("location_id") REFERENCES "locations"("id") ON DELETE CASCADE
);



-- quotes table

CREATE TABLE "quotes" (
    "id" INTEGER,
    "quote" TEXT,
    "author_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY ("author_id") REFERENCES "characters"("id") ON DELETE CASCADE
);


-- books table

CREATE TABLE "books" (
    "id" INTEGER,
    "isbn" TEXT,
    "title" TEXT,
    "publication_year" INTEGER,
    "pages" INTEGER,
    "description" TEXT,
    "author_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY ("author_id") REFERENCES "characters"("id") ON DELETE CASCADE
);

-- view about locations

CREATE VIEW "CHARACTERS AND LOCATION THEY VISITED" AS
SELECT "characters"."name" as "NAME OF CHARACTER", "locations"."name" as "LOCATION NAME WHERE HE/SHE BEEN"
FROM "residents_of_the_location"
JOIN "characters" ON "characters"."id" = "residents_of_the_location"."associated_characters_id"
JOIN "locations" ON "locations"."id" = "residents_of_the_location"."location_id";

CREATE VIEW "BOOKS IN ORDER" AS
SELECT "title", "publication_year" AS "year", "name" AS "author" FROM "books"
JOIN "characters" ON "characters"."id" = "books"."author_id"
ORDER BY "publication_year";

CREATE VIEW character_quotes AS
SELECT 
    c.name AS character_name,
    q.quote,
    q.id AS quote_id
FROM characters c
JOIN quotes q ON c.id = q.author_id
ORDER BY q.id;

-- indexes 

CREATE INDEX idx_characters_name ON characters(name);
CREATE INDEX idx_locations_name ON locations(name);
CREATE INDEX idx_residents_character ON residents_of_the_location(associated_characters_id);
CREATE INDEX idx_residents_location ON residents_of_the_location(location_id);
CREATE INDEX idx_quotes_author ON quotes(author_id);
CREATE INDEX idx_books_author ON books(author_id);
CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_books_year ON books(publication_year);
CREATE INDEX idx_books_author_year ON books(author_id, publication_year);


