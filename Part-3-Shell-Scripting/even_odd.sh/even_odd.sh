Even or odd (2 marks) – Accept a number as input and print whether it is even or odd.
ans
nano oddeven.sh

echo "Enter a number:"
read n

if ((n % 2 == 0))
then
    echo "Number is even"
else
    echo "Number is odd"
fi

cntrl o + entr
cntrl x

chmod +x oddeven.sh

./oddeven.sh
