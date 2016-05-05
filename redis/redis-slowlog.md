# slowlog

## config

* slowlog-log-slower-than 10000

* slowlog-max-len 128

## command

    slowlog get $num
    slowlog len
    slowlog reset
    
## information

    redis 127.0.0.1:6379> slowlog get 2
    1) 1) (integer) 14
       2) (integer) 1309448221
       3) (integer) 15
       4) 1) "ping"
    2) 1) (integer) 13
       2) (integer) 1309448128
       3) (integer) 30
       4) 1) "slowlog"
          2) "get"
          3) "100"
          
1. id
2. timestamp
3. nano second
4. command