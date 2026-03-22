name="Ali"
echo "My name is $name"


read -p "Enter you name: " fullname

echo "Welcome to another session $fullname"


read -p "Enter your age: " age


if [ $age -ge 18 ]; then
	echo "You are an adult."
else
	echo "You are a minor."
fi

echo "Files in this folder;"

for file in *; do
	echo " - $file"
done


echo "Script name: $0"
echo "First arg: $1"
echo "Second arg: $2"
