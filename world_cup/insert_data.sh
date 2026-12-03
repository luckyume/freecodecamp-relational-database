#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# games.csv sits next to this script
CSV_FILE="$(dirname "$0")/games.csv"

# start from empty tables so the script can be run again safely
echo "$($PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY")"

# read the CSV once and collect the rows, so the import needs only two more queries
declare -A SEEN_TEAMS
TEAM_ROWS=""
GAME_ROWS=""
LINE_NUMBER=0

while IFS="," read -r YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # skip the header line
  if [[ $YEAR == "year" ]]
  then
    continue
  fi
  LINE_NUMBER=$(( LINE_NUMBER + 1 ))

  # double any single quote so the text is safe inside SQL strings
  ROUND=${ROUND//\'/\'\'}
  WINNER=${WINNER//\'/\'\'}
  OPPONENT=${OPPONENT//\'/\'\'}

  # remember every team once
  for TEAM in "$WINNER" "$OPPONENT"
  do
    if [[ -z ${SEEN_TEAMS[$TEAM]} ]]
    then
      SEEN_TEAMS[$TEAM]=1
      TEAM_ROWS+="('$TEAM'),"
    fi
  done

  GAME_ROWS+="($LINE_NUMBER, $YEAR, '$ROUND', '$WINNER', '$OPPONENT', $WINNER_GOALS, $OPPONENT_GOALS),"
done < "$CSV_FILE"

# all teams in one insert
echo "$($PSQL "INSERT INTO teams(name) VALUES ${TEAM_ROWS%,}")"

# all games in one insert; team ids come from the teams table, matched by name
echo "$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
  SELECT g.year, g.round, w.team_id, o.team_id, g.winner_goals, g.opponent_goals
  FROM (VALUES ${GAME_ROWS%,}) AS g(line, year, round, winner, opponent, winner_goals, opponent_goals)
  INNER JOIN teams AS w ON w.name = g.winner
  INNER JOIN teams AS o ON o.name = g.opponent
  ORDER BY g.line")"
