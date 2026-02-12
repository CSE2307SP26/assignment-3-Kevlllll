#!/bin/bash

expo = expected output.txt
stuo = student output.txt

while read LINE
do
	names = echo $LINE 
        git clone https://github.com/CSE2307SP26/names.git
        cd names
        git checkout cipher
	git checkout `git rev-list -n 1 --before="2026-02-12 10:00" cipher`
	javac Cipher.java
	java Cipher
	if [[(-f expo) || (-f stuo) ]]
	then 
		if [cat expo = expected_grade_output.txt]
		then			
			echo "Score is 1"
		else
			echo "Score is 0"
		fi
	else
		"Score is 0"
	fi
cd ../
