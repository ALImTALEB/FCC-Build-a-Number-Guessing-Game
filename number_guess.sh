#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USERN=$($PSQL "SELECT username FROM users WHERE username='$USERNAME'")
GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")

if [[ $USERN ]] 
then
  echo "Welcome back, '$USERN'! You have played '$GAMES_PLAYED' games, and your best game took '$BEST_GAME' guesses."
else
  echo "Welcome, '$USERNAME'! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username, games_played, best_game) VALUES('$USERNAME', NULL, NULL);"

RANDOM_NUM=$((RANDOM % 1000 + 1))


while true; do
  echo "Guess the secret number between 1 and 1000:"
  read USER_INPUT
  if ! [[ $USER_INPUT =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else if [[ $USER_INPUT > RANDOM_NUM ]]
    then
      echo "It's lower than that, guess again:"
  else if [[ $USER_INPUT < RANDOM_NUM ]]
      echo "It's higher than that, guess again:"

done
