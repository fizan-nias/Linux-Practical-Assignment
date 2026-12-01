15. Replace ERROR with CRITICAL in a new file named server_critical.log. Do not overwrite server.log.
ans
sed "s/ERROR/CRITICAL/g" server.log > server_critical.log
