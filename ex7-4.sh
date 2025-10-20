#!/bin/bash
# Disc Exercise 7-4

# a) Has read permission to /etc/hosts
 [ -r /etc/hosts ] && echo "a) Yes" || echo "a) No"

# b) Has read and execute permission to /etc
 [ -r /etc -a -x /etc ] && echo "b) Yes" || echo "b) No"

# c) $TEST equals "success"
 TEST="success"
 [ "$TEST" = "success" ] && echo "c) Yes" || echo "c) No"

# d) $TEST equals $RESULT numerically
TEST=5; RESULT=5
 [ "$TEST" -eq "$RESULT" ] && echo "d) Yes" || echo "d) No"

# e) $TEST equals "success" and /etc/hosts exists
TEST="success"
[ "$TEST" = "sucess" -a -f /etc/hosts ] && echo "e) Yes" || echo "e) No"

# f) $TEST is "success" OR 5 OR equals $RESULT (numeric) 
 TEST="success"
 RESULT=5
 if [ "$TEST" = "success" ] || [ "$TEST" -eq 5 ] 2>/dev/null || [ "$TEST" -eq "$RESULT" ] 2>/dev/null
 then	 
   echo "f) Yes" 
else
   echo "f) No"
 fi
