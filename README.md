# Design Document

By Mikhail Tiurin

![moomins](moomins.png)
![certificate](CS50_SQL.png)


## Scope

### Purpose of the Database

The purpose of this database is to catalog and organize comprehensive information about the Moomin universe created by Tove Jansson. As someone who grew up watching the Japanese anime series about the Moomins, I wanted to create a structured repository that captures the characters, locations, their relationships, memorable quotes, and the books that bring this magical world to life.

### What is Included in Scope

The database includes:

* **Characters**: All major and minor characters from the Moomin universe, including Moomintroll, Snufkin, Little My, Snorkmaiden, and Tove Jansson herself as the creator
* **Locations**: Significant places in Moominvalley such as the Moominhouse, Snufkin's tent, the Lonely Mountains, Hattifatteners' Island, and other memorable locations
* **Residential Associations**: The connections between characters and the locations where they live, visit, or are associated with
* **Quotes**: Memorable quotes from characters throughout the Moomin stories
* **Books**: The complete collection of Moomin books with publication details and descriptions
* **Author Information**: Tove Jansson's biographical information as the creator of the Moomin universe

### What is Outside the Scope

The following are not included in this database:

* Specific plot details or chapter-by-chapter summaries of each book
* Information about the Japanese anime adaptation, translations, or other media adaptations
* Detailed timeline of events within the Moomin universe
* Merchandise, games, or commercial products related to Moomins
* Fan-created content or interpretations
* Voice actors, animators, or production details from adaptations
* Musical themes or soundtracks
* Theme park attractions or exhibitions

## Functional Requirements

### What Users Should Be Able to Do

Users of this database should be able to:

* **Search and retrieve** detailed information about any Moomin character, including their personality traits and role in the stories
* **Discover locations** in Moominvalley and learn which characters are associated with each place
* **Find memorable quotes** from specific characters
* **Browse the complete bibliography** of Moomin books with publication information
* **Explore relationships** between characters and locations to understand the geography of Moominvalley
* **Query character appearances** across different locations
* **Research Tove Jansson's** biographical information as the creator
* **Cross-reference** characters with their quotes and residential locations
* **Generate reports** on character distributions across locations
* **Track publication history** of the Moomin book series

### What is Beyond the Scope

Users should not expect to be able to:

* Access full text of the books (copyright protected content)
* Find information about adaptations, translations, or media versions
* Track character development across different books chronologically
* Access visual content like images, illustrations, or anime screenshots
* Find information about real-world Moomin events, museums, or attractions
* Generate interactive maps of Moominvalley
* Access community features like reviews, ratings, or discussions
* Track merchandise or collectibles

## Representation

### Entities

The database includes the following entities:

#### 1. Characters Table

**Attributes:**
* `id` (INTEGER, PRIMARY KEY): Unique identifier for each character
* `name` (TEXT, NOT NULL, UNIQUE): The character's name
* `description` (TEXT, NOT NULL): Detailed description of the character's personality, role, and significance

**Design Choices:**
* `id` as INTEGER PRIMARY KEY provides efficient indexing and foreign key relationships
* `name` is UNIQUE to prevent duplicate character entries
* `name` and `description` are NOT NULL because every character must have identifying information
* TEXT type for `description` allows for detailed character backgrounds of varying lengths

#### 2. Locations Table

**Attributes:**
* `id` (INTEGER, PRIMARY KEY): Unique identifier for each location
* `name` (TEXT, NOT NULL, UNIQUE): The location's name
* `description` (TEXT, NOT NULL): Detailed description of the place

**Design Choices:**
* Similar structure to characters table for consistency
* UNIQUE constraint on `name` prevents duplicate locations
* NOT NULL constraints ensure data integrity
* TEXT type accommodates detailed location descriptions

#### 3. Residents of the Location Table

**Attributes:**
* `associated_characters_id` (INTEGER, FOREIGN KEY): References characters(id)
* `location_id` (INTEGER, FOREIGN KEY): References locations(id)

**Design Choices:**
* Junction table implementing a many-to-many relationship
* No PRIMARY KEY needed as this is purely associative
* FOREIGN KEY constraints maintain referential integrity
* Allows characters to be associated with multiple locations and vice versa

#### 4. Quotes Table

**Attributes:**
* `id` (INTEGER, PRIMARY KEY): Unique identifier for each quote
* `quote` (TEXT): The actual quote text
* `author_id` (INTEGER, FOREIGN KEY): References characters(id)

**Design Choices:**
* `id` as PRIMARY KEY for efficient quote retrieval
* `author_id` with FOREIGN KEY links quotes to characters
* ON DELETE CASCADE ensures quotes are removed if a character is deleted
* TEXT type for `quote` allows for quotes of any length

#### 5. Books Table

**Attributes:**
* `id` (INTEGER, PRIMARY KEY): Unique identifier for each book
* `isbn` (INTEGER): International Standard Book Number
* `title` (TEXT): Book title
* `publication_year` (INTEGER): Year of publication
* `pages` (INTEGER): Number of pages
* `description` (TEXT): Book description/synopsis
* `author_id` (INTEGER, FOREIGN KEY): References characters(id) - links to Tove Jansson

**Design Choices:**
* `id` as PRIMARY KEY for efficient book identification
* `isbn` as INTEGER for standardized book identification
* `publication_year` and `pages` as INTEGER for numerical operations and sorting
* `author_id` links to characters table (Tove Jansson, id=32)
* TEXT types for variable-length textual content
* No NOT NULL constraints on most fields to accommodate missing data for some books

### Relationships

The entity relationship diagram below illustrates the connections between entities:
![diagram](relationship_diagram.png)

**Relationship Descriptions:**

1. **Characters to Quotes (One-to-Many)**
   - One character can have multiple quotes
   - Each quote is attributed to exactly one character
   - Implemented via `author_id` foreign key in quotes table
   - ON DELETE CASCADE ensures data integrity

2. **Characters to Locations (Many-to-Many)**
   - Characters can reside in or be associated with multiple locations
   - Locations can have multiple character residents
   - Implemented via `residents_of_the_location` junction table
   - Enables flexible geographical associations

3. **Characters to Books (One-to-Many)**
   - Tove Jansson (as a character entry) is the author of all books
   - One author can write multiple books
   - Implemented via `author_id` foreign key in books table
   - Links the creator to her creations

## Optimizations

### Indexes Created

Given the expected query patterns for this database, the following optimizations would be beneficial:

1. **Index on characters.name**
   ```sql
   CREATE INDEX idx_character_name ON characters(name);
   ```
   - Users will frequently search for characters by name
   - Speeds up character lookups and joins

2. **Index on locations.name**
   ```sql
   CREATE INDEX idx_location_name ON locations(name);
   ```
   - Facilitates quick location searches
   - Improves performance for location-based queries

3. **Index on residents_of_the_location (both columns)**
   ```sql
   CREATE INDEX idx_residents_character ON residents_of_the_location(associated_characters_id);
   CREATE INDEX idx_residents_location ON residents_of_the_location(location_id);
   ```
   - Optimizes queries finding all characters at a location
   - Speeds up queries finding all locations for a character
   - Essential for many-to-many relationship queries

4. **Index on quotes.author_id**
   ```sql
   CREATE INDEX idx_quotes_author ON quotes(author_id);
   ```
   - Enables fast retrieval of all quotes by a specific character
   - Improves JOIN performance between characters and quotes

5. **Index on books.publication_year**
   ```sql
   CREATE INDEX idx_books_year ON books(publication_year);
   ```
   - Allows chronological sorting and filtering
   - Useful for historical queries about publication timeline

### Views Created

**1. Character Locations View**
```sql
CREATE VIEW character_locations AS
SELECT 
    c.name AS character_name,
    l.name AS location_name,
    l.description AS location_description
FROM characters c
JOIN residents_of_the_location r ON c.id = r.associated_characters_id
JOIN locations l ON r.location_id = l.id
ORDER BY c.name, l.name;
```
- Simplifies queries for character residential information
- Commonly requested information presented in readable format

**2. Character Quotes View**
```sql
CREATE VIEW character_quotes AS
SELECT 
    c.name AS character_name,
    q.quote,
    q.id AS quote_id
FROM characters c
JOIN quotes q ON c.id = q.author_id
ORDER BY c.name;
```
- Makes it easy to browse quotes by character
- Eliminates need for repeated JOINs in common queries

**Why These Optimizations:**

These optimizations were chosen based on anticipated usage patterns:
- Fans searching for favorite characters and their homes
- Researchers exploring character relationships with locations
- Readers looking for memorable quotes
- Users browsing books chronologically
- The indexes significantly improve query performance for common operations while maintaining reasonable storage overhead

## Limitations

### Current Design Limitations

1. **No Timeline Information**
   - The database doesn't track when characters appeared in which books
   - Cannot query character development across the book series chronologically
   - No way to filter characters by their first appearance

2. **Limited Relationship Complexity**
   - Character-to-character relationships (friendships, family ties) are not explicitly modeled
   - Can infer relationships through shared locations but not direct connections
   - Missing relationship types like "friend of", "sibling of", "parent of"

3. **Single Author Assumption**
   - Books table assumes one author (Tove Jansson)
   - Doesn't account for collaborative works or guest authors
   - Lars Jansson's contributions to Moomin comics are not represented

4. **No Temporal Data**
   - Residential associations don't indicate time periods
   - Cannot represent that a character lived in different places at different times
   - No seasonal variations (e.g., Snufkin's migrations)

5. **Quote Context Missing**
   - Quotes are not linked to specific books
   - No page numbers or chapter references
   - Missing situational context for when quotes were said

6. **Limited Location Hierarchy**
   - Locations are flat; no parent-child relationships
   - Cannot represent that Snufkin's tent is "in" Moominvalley
   - Missing geographical relationships between locations

7. **Media Type Restrictions**
   - No support for images, illustrations, or multimedia
   - Cannot store character portraits or location maps
   - Missing visual elements crucial to the Moomin aesthetic

8. **Language Limitations**
   - Data is in English only
   - No support for multilingual content
   - Cannot represent original Finnish/Swedish names alongside translations

9. **Adaptation Information**
   - No data about the Japanese anime series that inspired this database
   - Missing information about other adaptations (films, TV series, comics)
   - Cannot track which stories were adapted to which media

10. **Static Data**
    - No mechanism to track data changes over time
    - Cannot audit when character descriptions were updated
    - No version control for evolving interpretations

### What Cannot Be Represented Well

- **Character arcs and development** across multiple books
- **Specific plot events** and story sequences
- **Character interactions** and dialogue beyond isolated quotes
- **Seasonal changes** in Moominvalley (hibernation, migrations)
- **The visual style** and artistic elements central to the Moomin world
- **Emotional relationships** and social dynamics between characters
- **Cultural adaptations** and international variations
- **The philosophical themes** woven throughout the stories
- **Music and songs** from the anime and other adaptations

Despite these limitations, the database effectively serves its core purpose: providing a structured, searchable repository of Moomin characters, locations, quotes, and books that captures the essence of this beloved universe while remaining simple enough to maintain and extend.