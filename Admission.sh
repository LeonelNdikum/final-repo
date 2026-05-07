#!/bin/bash

# Creating A university Admmsion form/Invoice

echo "==================================="

echo "Welcome to the University of Leonel"

echo "==================================="

# Choosing your MBA Course

echo " We offer the following courses"

sleep 2
echo " 1- MBA in Business Administration"

sleep 2
echo " 2- MBA in Public Law"

sleep 2
echo " 3- MBA Software engineering"

# Reading  and saving Applicant Input


read -p "what is your name:" name

# Specifying Valid  Options to choose

read -p "Hi $name .Please select a course(1-3):" course 

if [[ $course == 1 || $course == 2 || $course == 3 ]]; then


sleep 2

echo " Great choice $name !!! Your course summary can be seen below "


fi 

case $course in

		1) course="MBA in Business Administration"
		
		 Application_fee=1000

                Tuition=12000

                 Duration=1

		scholarship=2000
		 ;;
		
		2) course="MBA in Public Law"

                Application_fee=1000

                Tuition=15000

                Duration=1

		 scholarship=0

		 ;;


		3) course="MBA Software engineering" 

		 Application_fee=1000

                Tuition=18000

                Duration=2

		scholarship=2500 
		;;

		*)


sleep 2

echo "Invalid Option!!.Please try again"

exit 1
;;

esac

sleep 2
 

echo " ==========================="

echo "course choosen:$course"

echo " Application_fee:£$Application_fee"

echo "Tuition fee:£$Tuition"

echo "Duration : $Duration year(s)"

echo "scholarship: £$scholarship"

Total=$(( Application_fee + Tuition - scholarship ))

echo "Calculating Yearly total Cost"
sleep 2

echo "loading ----------"

sleep 3

echo "Total=£$Total"

read -p "Do you wish to summit your application;(yes/no)" response


if [[ $response == "yes" ]]; then

echo "Application summited successfully,We will contact you shortly"

else 

echo "Invalid option.please try again"

exit 1

fi
