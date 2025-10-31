#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USERN=$($PSQL "SELECT username FROM users WHERE username='$USERNAME'")
GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")

if [[ $USERN ]] 
then
  echo Welcome back, $USERN! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.

elif [[ -z $USERN ]]
  then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  ADDUSER=$($PSQL"INSERT INTO users(username, games_played, best_game) VALUES('$USERNAME', 0, null);")
fi

RANDOM_NUM=$((RANDOM % 1000 + 1))
NUMBEROFGUESSES=0

  echo "Guess the secret number between 1 and 1000:"
while true; do
  read USER_INPUT

  if ! [[ $USER_INPUT =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    ((NUMBEROFGUESSES++))

  elif [[ $USER_INPUT -gt $RANDOM_NUM ]]; then
    echo "It's lower than that, guess again:"
    ((NUMBEROFGUESSES++))

  elif [[ $USER_INPUT -lt $RANDOM_NUM ]]; then
    echo "It's higher than that, guess again:"
    ((NUMBEROFGUESSES++))

  elif [[ $USER_INPUT -eq $RANDOM_NUM ]]; then
    ((NUMBEROFGUESSES++))
    echo You guessed it in $NUMBEROFGUESSES tries. The secret number was $RANDOM_NUM. Nice job!

    BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME';")
    ADDGAMESPLAYED=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE username = '$USERNAME';")

    if [[ -z $BEST_GAME || $NUMBEROFGUESSES -lt $BEST_GAME ]]; then
      UPDATEDUSER=$($PSQL "UPDATE users SET best_game = $NUMBEROFGUESSES WHERE username = '$USERNAME';")
    fi

    break
  fi
done