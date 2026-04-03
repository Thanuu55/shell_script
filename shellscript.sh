#!/bin/bash
echo"================"
name="thanu"
age=21
echo"the name is:$name and the age is:$age original age"
unset age
age=18
echo "the name is:$name and the age is:$age fake age"
echo"================"
-------------------------------------------------------------------------------------------------------------------
#!/bin/bash
echo"================"
name="thanu"
age=21
echo"the name is:$name and the age is:$age original age"
readonly age
age=18
echo "the name is:$name and the age is:$age fake age"
echo"================"
--------------------------------------------------------------------------------------------------------------------
# addition of two variables
#!/bin/bash
a=10
b=20
c=$((a+b))
echo"the sum of $a and $b is:$c"
--------------------------------
bash dam.sh
# ------------------------------------------------------------------------------------------------------------------
# dynamic addition of two variables
#!/bin/bash
read -p "enter a value:" a
read -p "enter b value:" b
c=$((a+b))
echo "the sum of $a and $b is:$c"
-----------------------------------------------------------------------------------------------------------------
# passing arguements
#!/bin/bash
sum()
{
        echo "the sum of $1 and $2 is:$(($1+$2))"
}
sum $1 $2
----------------
 bash dam.sh 10 30
the sum of 10 and 30 is:40
 -------------------------------------------------------------------------------------------------------------------------

# method with returntype
#!/bin/bash
sum()
{
        a=10
        b=20
        c=$((a+b))
        echo $c
}
result=$(sum)

-----------------------------------------------------------------------------------------------------------------
# adding extra value to the previous o/p
#!/bin/bash
sum()
{
    a=10
    b=20
    c=$((a+b))
    echo $c
}
result=$(sum)
echo "the final result is:$((result+50))"
-----------------------------------------------------------------------------------------------------------------
sum()
{
    a=10
    b=20
    c=$((a+b))
    echo $c
    echo "hi am another echo..."
}
result=$(sum)
echo "the final result is:$result"
------------------------------------------------------------------------------------------------------------------
#!/bin/bash
sum()
{
    echo $(($1+$2))
}
result=$(sum $1+$2)
echo "the final result is:$result"

----------------------------------------------------------------------------------------------------------------
# local variable
#!/bin/bash
pkg="tomcat"
install()
{
    echo "the pkg is installing :$pkg"
}
config()
{
    local pkg="nginx"
    echo "the pkg is configured :$pkg"
}
install
config
echo "the final package is installed:$pkg"

--------------------------------------------------------------------------------------------------------------
#   global variable
#!/bin/bash 
 
 pkg="tomcat"
 install()
 {
    echo "the pkg is installing :$pkg"
 }
 config()
 {
    pkg="nginx"
    echo "the pkg is configured :$pkg"
 }
 install
 config
 echo "the final package is installed :$pkg"

 --------------------------------------------------------------------------------------------------------------
#  A function is calling another function passing parameters

pkg="tomcat"
install()
{
    echo "the pkg is installing :$pkg"
    config $1 $2
}
config()
{
    local pkg="nginx"
    echo "the pkg is configured :$pkg with $1 and $2"
}
install $1 $2
echo "the final package is installed :$pkg"

----------------------------------------------------------------------------------------------------------------
# switch case
#!/bin/bash

pkg="nginx"
case $pkg in
    "nginx")
       echo "am nginx"
       ;;
    "tomcat")
       echo "am tomcat"
       ;;
    "httpd")
       echo "am httpd"
       ;;
       *)
       echo "Invalid pkg"
       ;;
    esac
 -------------------------------------------------------------------------------------------------------------
 #!/bin/bash

 read -p "enter web server name:" pkg
 case $pkg in
 "nginx")
 echo "am nginx"
 ;;
 "tomcat")
 echo "am tomcat"
 ;;
 "httpd")
 echo "am httpd"
 ;;
 *)
 echo "invalid pkg"
 ;;
 esac

 --------------------------------------------------------------------------------------------------------------------
#!/bin/bash
 case $1 in
 "nginx")
 echo "i am nginx"
 ;;
 "tomcat")
 echo "i am tomcat"
 ;;
 "httpd")
 ;;
 *)
 echo "invalid pkg"
 ;;
 esac

 ----------------------------------------------------------------------------------------------------------------
# switch case with function
#!/bin/bash

add()
{
    echo "am add function"
}
multi()
{
    echo "am multi function"
}
case $1 in
"add")
echo "am calling add func"
add
;;
"multi")
echo "am calling multi func"
multi
;;
*)
echo "invalid func/arg"
;;

-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

add()
{
echo "am add function"
}
multi()
{
echo "am multi function"
}
case $1 in
"add")
add
;;
"multi")
multi
;;
*)
echo "Invalid func"
;;

----------------------------------------------------------------------------------------------------------------
#!/bin/bash

if[10 -e 10]
then
echo "I am from if block"
fi
-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

if[10 -ne 10]
then
echo "am from if block"
else
echo "am from else block"
fi

-------------------------------------------------------------------------------------------------------------------
elif block /else if block
#!/bin/bash

if[10 -ne 10]
then
echo "am from if block"
elif[10 -ge 10]
then
echo "am from elif block"
then
echo "am from else block"
fi

----------------------------------------------------------------------------------------------------------------------
#!/bin/bash

if[$1 -gt $2]
then
echo [$1 -lt $2]
then
echo "$1 is lessthan $2"
else
echo "$1 is equals to $2"
fi

-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

sum()
{
if[$1 -eq $2];
then
echo "$1 is equals to $2"
else
echo "$1 is not equals to $2"
fi
}
sum $1 $2

------------------------------------------------------------------------------------------------------------------
# if condition with switch case
#!/bin/bash

case $1 in
"equals")
if[$2 -eq $3];
then
echo "$2 is equal to $3"
fi
;;
"not equals")
if[$2 -ne $3];
then
echo "$2 is not equals to $3"
fi
;;
*)
echo "invalid arg"
;;
esac

# bash sam.sh "equals" 10 10
-----------------------------------------------------------------------------------------------------------------------
# for loop
# To print 1 to 10
#!/bin/bash

for i in{1..10}
do
echo $i
done

-------------------------------------------------------------------------------------------------------------------
#  To print 10 to 1

for i in{10..1}
do
echo $i
done

----------------------------------------------------------------------------------------------------------------
# To print odd

for i in{1..10..2}
do
echo $i
done

-----------------------------------------------------------------------------------------------------------
#!/bin/bash
# to print tables

for i in{1..10}
do
echo "$1*$i=$(($1*$i))"
sleep 2
done

-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

while true;do
echo "hello...!"
sleep 2
done

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

num=$1
while[[$num -le 10]]; do
echo "hello.....!!!=$num"
sleep 2
((num++))
done

----------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-------------"
if[-f ./filename.sh];then
echo "file is present"
else
echo "file is not present"
fi
echo "----------------"

---------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "----------------"
file="/root/filename.sh"
jsp()
{
    if [-f $ file];then
    echo "file is present"
    else
    echo "file is not present"
}
fi
jsp
echo "------------------"

--------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-------------"
if[-f/root/filename.sh];then
echo "file is present"
else
echo "file is not present"
fi
echo "----------------"

--------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "------------------------"
File="/root/filename.sh"
if[-f $ File];then
echo "file is present"
else
echo "file is not present"
fi
echo "-------------------------"

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-----------------------"
file="/root/file.sh"
if[-f $ file];then
echo "file is present"
else
echo "file is not present"
fi
-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-------------------------"
jsp()
{
    localfile="/root/filename.sh"
    if[-f$file];then
echo "file is present"
else
echo "file is not present"
fi
}
jsp
echo "----------------------------"

----------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "------------------------"
jsp()
{
    localfile ="$1"
    if[-f $ file]; then
    echo "file is present"
    else
    echo "file is not present"
    fi 
}
src="/root/filename.sh"
jsp$src
echo "--------------------------"

---------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-------------------"
jsp()
{
    localfile="$1"
    if[-f $ file];then
    echo "file is present"
    else
    echo "file is not present"
    touch$file
    ls-l
    fi
}
jsp$1
echo "--------------------"

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "-------------------"
jsp()
{
    local src="/root"
    local dir="backup"
    if[-d $src/$dir]; then
    echo "dir is present";
    else
    echo "dir is not present"
    fi
}
jsp

---------------------------------------------------------------------------------------------------------------
#!/bin/bash

jsp()
{
    local src="/root"
    if[-d $ src/$1]; then
    echo "dir is present"
    else
    echo "dir is not present"
fi
}
jsp $1

--------------------------------------------------------------------------------------------------------------------
#!/bin/bash

src="/root"
jsp()
{
    if [-d $src/$1]; then
    echo "dir is present"
    else
    echo "dir is not present"
    fi
}
jsp $1

----------------------------------------------------------------------------------------------------------------
#!/bin/bash

src="/root"
jsp()
{
    if [-d $src/$1]; then
    echo "dir is present"
    else
    echo "dir is not present"
    mkdir "$src/$1"
    ls-l
    fi
}
jsp $1

----------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "----------------"
if command -v git; then
echo "git is installed"
else
echo "git is not installled"
fi
echo "----------------"

-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "----------------"
src="git"
if command -v$svc; then
echo "git is installed"
else
echo "git is not installled"
fi
echo "----------------"

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

echo "----------------"
istall()
{
   if command -v$1; then
echo "git is installed"
else
echo "git is not installled"
fi 
}
install $1
echo "----------------"

---------------------------------------------------------------------------------------------------------------------
#!/bin/bash

for i in a.js b.js c.js; do
echo "the file name is:$1"
done

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files="a.js b.js c.js"
for i in $files; do
echo "the file name is:$1"
done
---------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files="a.js b.js c.js"
for i in $ files;do
echo "the file name is:$i"

-------------------------------------------------------------------------------------------------------------------
# To fetch all the files from current directory
#!/bin/bash

for i in ./*;do
echo "the file name is:$i"
done

-------------------------------------------------------------------------------------------------------------------
#!/bin/bash

for i in ./*.js;do
echo "the file name is:$i"
done

-------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files="*" / *
for i in $files;do
echo "the file name is:$i"
done

------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files=*.js
for i in $files;do
echo "the file name is:$i"
done

-----------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files=/etc/*
for i in $files;do
echo "the file name is:$i"
done

--------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files="/etc/*.conf"
for i in $files;do
echo "the file name is:$i"
done
----------------------------------------------------------------------------------------------------------------------
#!/bin/bash

files="$1"
for i in $files;do
echo "the file name is:$i"
done
----------------------------------------------------------------------------------------------------------------
#!/bin/bash

sum()
{
    local files=$1
    for i in $files;do
    echo "the file name is:$1"
    done
}
sum "$i"

----------------------------------------------------------------------------------------------------------------------
# To get the count of file from the given directory
#!/bin/bash

count=0
sum()
{
    local files=$1
    for i in $files;do
    ((count++))
    done
}
sum "$1"
echo "the total count is:$count"

-------------------------------------------------------------------------------------------------------------------
#!/bin/bash

sum()
{
    local src=$1
    local src=$2
    for i in $src;do
    cp $i $dest
    done
}
sum "$1" "$2"

-----------------------------------------------------------------------------------------------------------------
#!/bin/bash

sum()
{
    local src=$1
    local dest=$2
    for i in $src;do
    cp $i $dest
    done
}
add()
{
    local src=$1
    local dest=$2
    for i in $src;do
    mv $i $dest
    done
}
echo "selecting case and operation"
case $1 in
"copy")sum "$2" "$3";;
*)
echo "invalid operation";;
esac

----------------------------------------------------------------------------------------------------------------------
# To create and generate files with particular timestamp
#!/bin/bash

Jsp=$(date+%H%M)
echo $Jsp
------------------------------------------------------------------------------------------------------------------
#!/bin/bash

Jsp=$(date + %H%M%S)
path="/root"
touch $path/amazon-$Jsp.txt

---------------------------------------------------------------------------------------------------------------
#!/bin/bash(to generate multiple logs)

Jsp=$(date+%H%M%s)
path="/root"
Dir=$1
Project()
{
    if [-d $ path/$DIR];then
echo "dir is present"
echo "generate logs in this dir"
touch $path/$DIR/login-$Jsp.log
else
echo "dir is not present"
mkdir $path/$DIR
ls-l
touch $path/$DIR/login-$Jsp.log
fi
}
Project

-----------------------------------------------------------------------------------------------------------------