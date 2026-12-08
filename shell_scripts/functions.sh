
#!/bin/bash

function is_prime(){

echo "Enter the number: "
read num

if [[ $num -le 1 ]]
then
    echo "$num is not a prime number"
    return
fi

for (( i=2 ; i<=num/2; i++))
do
	if [[ $((num%i)) -eq 0 ]]
	then
	    echo "$num is not a prime number"
	    break
	fi

	
	
done

if [[ $i -gt num/2 ]]
then 
    echo "$num is a prime number"
fi

}
is_prime
