#!/usr/bin/env bash
# Guess how many regular files are in the current directory.
count_files() {
  find . -maxdepth 1 -type f | wc -l
}

answer=$(count_files)
attempts=0

echo "How many files are in the current directory?"
while true; do
  read -rp "Enter a non-negative integer: " guess
  # Validate integer input
  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    echo "That's not a valid number. Try again."
    continue
  fi

  attempts=$((attempts + 1))

  if (( guess < answer )); then
    echo "Too low. Keep going."
  elif (( guess > answer )); then
    echo "Too high. Try smaller."
  else
    echo "Correct! 🎉 There are $answer files. Attempts: $attempts."
    break
  fi
done
