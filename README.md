# freeCodeCamp Relational Database Certification Projects

My solutions to the five required projects of freeCodeCamp's
[Relational Database certification](https://www.freecodecamp.org/learn/relational-database/).
I built them in freeCodeCamp's CodeRoad virtual machine and checked them against the tutorials' tests.

| Project | Folder | Files |
| --- | --- | --- |
| Build a Celestial Bodies Database | [`celestial_bodies/`](celestial_bodies) | `universe.sql` |
| Build a World Cup Database | [`world_cup/`](world_cup) | `worldcup.sql`, `insert_data.sh`, `queries.sh` |
| Build a Salon Appointment Scheduler | [`salon/`](salon) | `salon.sql`, `salon.sh` |
| Build a Periodic Table Database | [`periodic_table/`](periodic_table) | `periodic_table.sql`, `element.sh` |
| Build a Number Guessing Game | [`number_guessing_game/`](number_guessing_game) | `number_guess.sql`, `number_guess.sh` |

## What each project does

- **Celestial Bodies**: a `universe` database with five related tables: `galaxy`, `star`,
  `planet_type`, `planet` and `moon`. It holds real astronomical data: 6 galaxies, 8 stars,
  14 planets and 26 moons.
- **World Cup**: `insert_data.sh` loads `games.csv` (the last three rounds of the 2014 and
  2018 World Cups) into the `teams` and `games` tables with a few batched queries.
  `queries.sh` answers statistics questions with SQL.
- **Salon Appointment Scheduler**: an interactive Bash program that lists services,
  recognizes returning customers by phone number, registers new ones and books appointments.
- **Periodic Table**: fixes a flawed `periodic_table` database (renamed columns,
  constraints, a new `types` table, cleaned values, two new elements). `element.sh` looks up
  an element by atomic number, symbol or name.
- **Number Guessing Game**: a terminal game that picks a random number from 1 to 1000. It
  remembers each player's number of games and their best game in the `number_guess` database.

## Run it yourself

The dumps were made with `pg_dump -cC --inserts`. Each one re-creates its database:

```bash
psql -U postgres < celestial_bodies/universe.sql
psql -U postgres < world_cup/worldcup.sql
psql -U postgres < salon/salon.sql
psql -U postgres < periodic_table/periodic_table.sql
psql -U postgres < number_guessing_game/number_guess.sql
```

The scripts connect as the PostgreSQL user `freecodecamp`, as in the course environment:

```bash
./world_cup/queries.sh
./salon/salon.sh
./periodic_table/element.sh Ne
./number_guessing_game/number_guess.sh
```

`insert_data.sh` expects `games.csv` from the course next to it.

Built with PostgreSQL, Bash and Git.
