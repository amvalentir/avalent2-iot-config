#!/bin/bash

set -e
DIR=$(cd "$(dirname "$0")" && pwd)
#echo "$DIR"
if [ -f $DIR/check_resource.sh ]
    then bash "$DIR/check_resource.sh" 30 15 4
fi

#apt -get update
#apt-get install -y curl ca-certificates
    