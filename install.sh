			 
#!/bin/bash
#echo "ce faci ua "
os=`cat /etc/os-release | grep -w "NAME" | awk -F"=" '{print $2}' | tr -d \"`
echo $os
status=$(systemctl status mysql | grep -m1 'Active:' | awk '{print $2}')
echo $status
if [[ $os == Ubuntu ]]; then
     echo $status
fi

if [[ $status ==  active ]]; then
	echo "e ok"
elif [[ $status == inactive ]]; then
	sudo systemctl start mysql
	status=$(systemctl status mysql | grep -m1 'Active:' | awk '{print $2}')
	 echo $status
fi
   

