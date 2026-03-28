# Creating a variable
name="Ali"

# echo used to print outcome on the terminal
echo "My name is $name"

# read is used to ask for user input
read -p "Enter you name: " fullname

echo "Welcome to another session $fullname"


read -p "Enter your age: " age

# conditional statement to check whether a user is an adult or a minor
if [ $age -ge 18 ]; then
	echo "You are an adult."
else
	echo "You are a minor."
fi

# using for loop to loop through the files in the current folder and print them
echo "Files in this folder;"

for file in *; do
	echo " - $file"
done

# using a while loop to display count so long as the count is less than 5
count=1
while [ $count -le 5 ]; do
	echo "Count $count"
	((count++))
done

# Creating a function
greet(){
	echo "Hello, $1!"
}
greet "Mary"

# Writing into a file
echo "Hello, World!" > output.txt
