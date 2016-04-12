# 详解 redis info
系统中如果使用了 redis，我们如果想要知道 redis 运行的现状，一般会使用
* info，查询 redis 运行情况
* slowlog，查询 redis 慢查询日志

本文先了解一下通过 redis info 能知道些什么。

## 命令

[INFO](http://redis.io/commands/INFO) 命令返回一些服务的统计信息，使用的是非常简单的格式，既容易被计算机所解析，也容易阅读。如下的可选参数，用来选择一个指定的信息区域：

* server: Redis server 的概况
* clients: 客户端连接相关区域
* memory: 内存使用相关信息
* persistence: 持久化 RDB and AOF 相关信息
* stats: 一般统计信息
* replication: Master/slave 主从复制相关嘻嘻
* cpu: CPU 使用的一些统计信息
* commandstats: Redis 命令的一些统计信息
* cluster: Redis Cluster 组相关信息
* keyspace: 数据库 keyspace 相关信息