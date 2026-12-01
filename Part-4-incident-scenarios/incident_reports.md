23. Check filesystem usage and identify the affected mount point.
ans df -h 

24. Identify which directories are consuming the most space.
ans
du -sh /*

25. Find files larger than 500 MB (if any exist in your lab).
ans 
find / -type f -size +500M

26. Identify old log files and explain a safe cleanup or archival approach.
ans
find /var/log -type f -name "*.log" -mtime +30


27. After your simulated remediation, verify disk usage again.
ans
df -h

Incident 2: Application login failure 
28. Extract all ERROR messages and count them.
ans
grep "ERROR" application.log
grep -c "EEROR" application.log

29. Extract timestamps and error messages only.
ans
grep "ERROR" application.log | awk '{print $1}'

30. Identify the first and last error entries
ans 
grep -i "error" application.log | head -n 1
grep -i "error" application.log | tail -n 1

31. Create a separate report in which ERROR is replaced with CRITICAL.
ans
sed 's/ERROR/CRITICAL/g' application.log > application_critical.log

32. Write or adapt a script that alerts when the error count is greater than 3
ans

nano error_alert.sh

echo "Enter log file path:"
read logfile

if [ -f "$logfile" ]
then
    error_count=$(grep -c "ERROR" "$logfile")

    echo "Total errors: $error_count"

    if [ "$error_count" -gt 3 ]
    then
        echo "ALERT: Error count is greater than 3"
    else
        echo "OK: Error count is normal"
    fi

else
    echo "Log file not found"
fi

chmod +x error_alert.sh
./error_alert.sh

33. List two or more next investigations that could help find the root cause. Do not claim the log alone proves the database is down.
ans 
??

Incident 3: High CPU and memory 
34. Show how you would inspect CPU, memory and system load.
ans
top	Shows live CPU and process usage
free -h	Shows memory usage
uptime	Shows system load

35. Identify the processes consuming the most CPU and memory.
ans 
??

36. Explain how to inspect a process by PID.
ans
?

37. Explain the difference between kill and kill -9, and when force termination should be avoided.
ans
kill pid1 - kill requests the process to terminate gracefully. It gives the process an opportunity to clean up.

kill -9 pid1 - kill -9 forces the process to stop immediately.

Incident 4: Permission denied
38. Inspect the file's permissions and ownership.
ans
ls -l

39. Explain rwxr-xr-x in terms of owner, group and others.
ans 
rwx
Owner

Read, write, execute

r-x
Group

Read, execute

r-x
Others

Read, execute

40. Show how to grant execute permission to the appropriate user/group without making the file worldwritable.
ans 
chmod u+x filename.txt giving user execute permission
chmod g+x filename.txt giving group execute permission

41. Explain the difference between chmod and chown.
ans
Command	Purpose
chmod	Changes permissions
chown	Changes ownership

42. Verify the change and explain what you would check if execution still fails.
ans 
run ls -l 
then run the file by using ./filename.sh
