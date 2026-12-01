B. employees.txt tasks
vi employee.txt
i
101,Rahul,DevOps,45000,Bangalore
102,Amit,Testing,35000,Hyderabad
103,Priya,DevOps,55000,Pune
104,John,Support,30000,Chennai
105,Neha,Testing,40000,Bangalore
106,Arun,DevOps,60000,Hyderabad
107,Meena,Support,32000,Pune
108,Kiran,Testing,42000,Chennai

esc + sht : +wq
cat employuee.txt

since it is comma sepaerted we have to use -F','

16. Display only employee names and departments.
ans 
awk -F',' '{print $2,$3}' employee.txt

17. Display employees working in DevOps.
ans 
awk -F',' '$3=="DevOps"{print}' employee.txt

18. Display employees whose salary is greater than 40000.
ans
awk -F',' '{if($4 > 40000) print}' employee.txt

19. Display employees based in Bangalore.
ans
awk -F',' '$5=="Bangalore"{print}' employee.txt

20. Count the number of employees in each department.
ans

21. Display the employee record with the highest salary.
ans

22. Sort employee records by salary
ans 
sort -t',' -k4,4n employee.txt
