
#!/bin/bash

n=1
while [[ $n -le 10 ]]

do
    if [[ $((n%2)) -eq 0 ]]
   
    then
	  echo "$n"
	 
    fi

    n=$((n+1))
done
	   
