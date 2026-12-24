#!/bin/bash
# to_cave.sh [NAME=VALUE ...]: starts the game on the phone and leaves it in the first cave (about a minute)
P=$(dirname $0)/phone.sh; bash $P start "$@"; sleep 9; bash $P press 8 w2 8 w2 4000 w4 8 w1 4000 w3 8 w1 4000 w3 8 w1 4000 w3 8 w1 4000 w3 4000 w3 4000 w4 4000 w2 4000 w3 4000 w2 4000 w2 4000 w1
