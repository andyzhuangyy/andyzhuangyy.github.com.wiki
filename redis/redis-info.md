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

## 内容详解

### server section

* redis_version: Version of the Redis server
* redis_git_sha1: Git SHA1
* redis_git_dirty: Git dirty flag
* os: Operating system hosting the Redis server
* arch_bits: Architecture (32 or 64 bits)
* multiplexing_api: event loop mechanism used by Redis
* gcc_version: Version of the GCC compiler used to compile the Redis server
* process_id: PID of the server process
* run_id: Random value identifying the Redis server (to be used by Sentinel and Cluster)
* tcp_port: TCP/IP listen port
* uptime_in_seconds: Number of seconds since Redis server start
* uptime_in_days: Same value expressed in days
* lru_clock: Clock incrementing every minute, for LRU management

### client section

* connected_clients: Number of client connections (excluding connections from slaves)
* client_longest_output_list: longest output list among current client connections
* client_biggest_input_buf: biggest input buffer among current client connections
* blocked_clients: Number of clients pending on a blocking call (BLPOP, BRPOP, BRPOPLPUSH)

### memory section

* used_memory: total number of bytes allocated by Redis using its allocator (either standard libc, jemalloc, or an alternative allocator such as tcmalloc
* used_memory_human: Human readable representation of previous value
* used_memory_rss: Number of bytes that Redis allocated as seen by the operating system (a.k.a resident set size). This is the number reported by tools such as top(1) and ps(1)
* used_memory_peak: Peak memory consumed by Redis (in bytes)
* used_memory_peak_human: Human readable representation of previous value
* used_memory_lua: Number of bytes used by the Lua engine
* mem_fragmentation_ratio: Ratio between used_memory_rss and used_memory
* mem_allocator: Memory allocator, chosen at compile time

### persistence section

* loading: Flag indicating if the load of a dump file is on-going
* rdb_changes_since_last_save: Number of changes since the last dump
* rdb_bgsave_in_progress: Flag indicating a RDB save is on-going
* rdb_last_save_time: Epoch-based timestamp of last successful RDB save
* rdb_last_bgsave_status: Status of the last RDB save operation
* rdb_last_bgsave_time_sec: Duration of the last RDB save operation in seconds
* rdb_current_bgsave_time_sec: Duration of the on-going RDB save operation if any
* aof_enabled: Flag indicating AOF logging is activated
* aof_rewrite_in_progress: Flag indicating a AOF rewrite operation is on-going
* aof_rewrite_scheduled: Flag indicating an AOF rewrite operation will be scheduled once the on-going RDB save is complete.
* aof_last_rewrite_time_sec: Duration of the last AOF rewrite operation in seconds
* aof_current_rewrite_time_sec: Duration of the on-going AOF rewrite operation if any
* aof_last_bgrewrite_status: Status of the last AOF rewrite operation

optional:

If AOF is activated, these additional fields will be added:

* aof_current_size: AOF current file size
* aof_base_size: AOF file size on latest startup or rewrite
* aof_pending_rewrite: Flag indicating an AOF rewrite operation will be scheduled once the on-going RDB save is complete.
* aof_buffer_length: Size of the AOF buffer
* aof_rewrite_buffer_length: Size of the AOF rewrite buffer
* aof_pending_bio_fsync: Number of fsync pending jobs in background I/O queue
* aof_delayed_fsync: Delayed fsync counter

If a load operation is on-going, these additional fields will be added:

* loading_start_time: Epoch-based timestamp of the start of the load operation
* loading_total_bytes: Total file size
* loading_loaded_bytes: Number of bytes already loaded
* loading_loaded_perc: Same value expressed as a percentage
* loading_eta_seconds: ETA in seconds for the load to be complete

### stats section

* total_connections_received: Total number of connections accepted by the server
* total_commands_processed: Total number of commands processed by the server
* instantaneous_ops_per_sec: Number of commands processed per second
* rejected_connections: Number of connections rejected because of maxclients limit
* expired_keys: Total number of key expiration events
* evicted_keys: Number of evicted keys due to maxmemory limit
* keyspace_hits: Number of successful lookup of keys in the main dictionary
* keyspace_misses: Number of failed lookup of keys in the main dictionary
* pubsub_channels: Global number of pub/sub channels with client subscriptions
* pubsub_patterns: Global number of pub/sub pattern with client subscriptions
* latest_fork_usec: Duration of the latest fork operation in microseconds

### replication section

* master_host: Host or IP address of the master
* master_port: Master listening TCP port
* master_link_status: Status of the link (up/down)
* master_last_io_seconds_ago: Number of seconds since the last interaction with master
* master_sync_in_progress: Indicate the master is syncing to the slave

If a SYNC operation is on-going, these additional fields are provided:

* master_sync_left_bytes: Number of bytes left before syncing is complete
* master_sync_last_io_seconds_ago: Number of seconds since last transfer I/O during a SYNC operation

If the link between master and slave is down, an additional field is provided:

* master_link_down_since_seconds: Number of seconds since the link is down

The following field is always provided:

* connected_slaves: Number of connected slaves

For each slave, the following line is added:

* slaveXXX: id, IP address, port, state

### cpu section

* used_cpu_sys: System CPU consumed by the Redis server
* used_cpu_user:User CPU consumed by the Redis server
* used_cpu_sys_children: System CPU consumed by the background processes
* used_cpu_user_children: User CPU consumed by the background processes

### command stats section

* cmdstat_XXX: calls=XXX,usec=XXX,usec_per_call=XXX

### cluster section

* cluster_enabled: Indicate Redis cluster is enabled

### keyspace section

* dbXXX: keys=XXX,expires=XXX

