create Ubuntu Server VM

install git

install python3 and pip

install postgres or use docker postgres

install dart sdk

install flutter sdk

install serverpod cli

clone the Cricket-Flutter repo

verify backend and scripts folders exist

run serverpod create cricket_backend inside backend folder

wait for dependencies to install

confirm cricket_backend_server, cricket_backend_client, cricket_backend_flutter created

move scripts (skills.txt, seed_skills.py, generate_players.py) into backend/scripts

create initial migration folder inside cricket_backend_server/migrations

place schema SQL into up.sql and down.sql

run dart bin/main.dart --apply-migrations to create database tables

cd into backend/scripts

run seed_skills.py to load skills from skills.txt

run generate_players.py to create 8 teams and 1000 players with random skills

cd back into cricket_backend_server

run dart run build_runner build to regenerate protocol

start server with dart bin/main.dart or docker compose up

verify database contains skills, teams, players, and player_skills

commit changes to git

push to remote repo

