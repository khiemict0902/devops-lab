#!/bin/bash

list=($(ls src))
echo "list service: ${list[@]}" 
echo "Start building docker"

for s in ${list[@]}
do
	echo "Building $s ................."
	if [[ "$s" == "cartservice" ]]; then
	docker build -t $s':v1' '../src/'$s'/src'
	else
	docker build -t $s':v1' '../src/'$s
	fi
done


