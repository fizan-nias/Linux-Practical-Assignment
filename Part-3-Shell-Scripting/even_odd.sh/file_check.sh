File check (3 marks) – Accept a file path and report whether the file exists. If it exists, also report whether it is readable and writable.
ans 

nano file_check.sh
echo "enter your file path:"
read file

if [ -f $file ]
then 
        echo "file exist"
        if [ -r $file ]
        then 
        echo "file is readable"
        else 
        echo "file is not readable"
        fi
        if [ -w $file ]
        then 
        echo "file is writable"
        else 
        echo "file is not writable"
        fi
else 
echo "file doesnt exist"
fi

cntrl o + entr
cntrl x

chmod +x oddeven.sh

./file_check.sh
