-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c rafi_db 



-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS game_players;
DROP TABLE IF EXISTS games;
DROP TABLE IF EXISTS players;
DROP TABLE IF EXISTS teams;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL

);

CREATE TABLE players (
    player_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL, 
    team_id INT REFERENCES teams(team_id)
);

CREATE TABLE games (
    game_id SERIAL PRIMARY KEY,
    home_team_id INT REFERENCES teams(team_id),
    away_team_id INT REFERENCES teams(team_id),
    game_on DATE NOT NULL

);

CREATE TABLE players_joined_games (
    players_joined_games_id SERIAL PRIMARY KEY, 
    game_id INT REFERENCES games(game_id),
    player_id INT REFERENCES players(player_id), 
    UNIQUE (game_id, player_id)
);
-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO teams (name)
VALUES 
('Barcelona'),
('Manchester City'),
('Miami City');

INSERT INTO players (first_name, last_name, team_id)
VALUES 
('Yoseph', 'Jacob', 1),
('Shnayder', 'Ishmael', 2),
('Adam', 'Issac', 3);

INSERT INTO games (home_team_id, away_team_id, game_on)
VALUES 
(1, 2, '2026-4-10'),
(2, 3, '2026-4-15'), 
(3, 1, '2026-4-20');

INSERT INTO players_joined_games (game_id, player_id)
VALUES 
(1,1),
(1,2), 
(2, 3);