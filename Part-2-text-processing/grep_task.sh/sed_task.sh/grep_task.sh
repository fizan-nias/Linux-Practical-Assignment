Part 2 – Text processing and log analysis (20 marks)

A. server.log tasks

nano server.log

INFO Application started
INFO User login successful
ERROR Database connection failed
WARNING Disk usage reached 80%
INFO Backup completed
ERROR Payment service unavailable
ERROR Database connection timeout
WARNING Memory usage reached 90%
INFO Application restarted
ERROR Server connection refused
INFO User logout successful
WARNING CPU usage reached 85%

cntrl+o to save 
entr 
cntrl x

cat server.log (to display content)

9. Display all ERROR lines.
ans  
grep "ERROR" server.log

10. Count the ERROR lines.
ans 
grep -wc "ERROR" server.log

11. Display all WARNING lines.
ans
grep "WARNING" server.log

12. Find lines containing Database
ans 
grep "Database" server.log

13. Display the first five lines and last three lines.
ans
first 5 
head -n 5 server.log
last 3
tail -n 3 server.log

14. Search for error regardless of letter case.
ans
grep -i "error" server.log
