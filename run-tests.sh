#!/bin/bash
set -e # Termine immédiatement si une commande s'arrête avec un code de retour non nul.

COVERAGE_FOLDER="${CI_COVERAGE_FOLDER:-coverage/olympic-games-starter/}"
TEST_FOLDER="${CI_TEST_FOLDER:-test-results}"

npm install
npm run build

if [ $? -ne 0 ]; then
  echo "Erreur Lors du build"
  exit 1
fi

npm run test -- --code-coverage

if [ $? -ne 0 ]; then
  echo "Erreur Lors des tests"
  exit 1
fi

rm -rf "$TEST_FOLDER"
mv "./$COVERAGE_FOLDER" "$TEST_FOLDER"

if ! [ -f "$TEST_FOLDER/index.html" ]; then
  echo "Erreur Lors de la récupération du rapport"
  exit 1
fi

