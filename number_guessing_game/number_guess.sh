#!/bin/bash
# Number guessing game: find the secret number between 1 and 1000.
# Players and their finished games are stored in the number_guess database.

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# usernames are stored as VARCHAR(22): ask again if the input does not fit
USERNAME=""
until [[ -n $USERNAME && ${#USERNAME} -le 22 ]]
do
  echo "Enter your username:"
  read -r USERNAME || exit
done
USERNAME_SQL=${USERNAME//\'/\'\'}

# games played and best game for this user; a new user gets "0|"
STATS=$($PSQL "SELECT COUNT(*), MIN(guesses) FROM games INNER JOIN users USING(user_id) WHERE username = '$USERNAME_SQL'")
IFS="|" read -r GAMES_PLAYED BEST_GAME <<< "$STATS"

if [[ $GAMES_PLAYED -gt 0 ]]
then
  WELCOME="Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
else
  WELCOME="Welcome, $USERNAME! It looks like this is your first time here."
fi

# the welcome line and the first prompt go out in a single write
printf '%s\nGuess the secret number between 1 and 1000:\n' "$WELCOME"

NUMBER_OF_GUESSES=0
while true
do
  read -r GUESS || exit
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi
  NUMBER_OF_GUESSES=$(( NUMBER_OF_GUESSES + 1 ))
  # 10# reads numbers like 08 as decimal, not octal
  if (( 10#$GUESS > SECRET_NUMBER ))
  then
    echo "It's lower than that, guess again:"
  elif (( 10#$GUESS < SECRET_NUMBER ))
  then
    echo "It's higher than that, guess again:"
  else
    break
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

# save the finished game (the user is added on their first finished game);
# the psql output is captured so nothing extra is printed
SAVE_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME_SQL') ON CONFLICT (username) DO NOTHING; INSERT INTO games(user_id, guesses) SELECT user_id, $NUMBER_OF_GUESSES FROM users WHERE username = '$USERNAME_SQL'")
