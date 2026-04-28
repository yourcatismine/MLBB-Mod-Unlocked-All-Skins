.class public Lcom/moba/unityplugin/cpu/CPUTools;
.super Ljava/lang/Object;
.source "CPUTools.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CPUTools"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppCpuTime()J
    .locals 5

    const-string v0, "/proc/"

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/stat"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x3e8

    invoke-direct {v2, v3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xd

    :try_start_1
    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const/16 v3, 0xe

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    add-long/2addr v1, v3

    const/16 v3, 0xf

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    add-long/2addr v1, v3

    const/16 v3, 0x10

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    add-long/2addr v1, v3

    goto :goto_1

    :catch_1
    const-wide/16 v1, 0x0

    :goto_1
    return-wide v1
.end method

.method public static getCpuRate(J)Lcom/moba/unityplugin/cpu/CPURate;
    .locals 5

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getSysCpuTime()Lcom/moba/unityplugin/cpu/SysStat;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getAppCpuTime()J

    move-result-wide v1

    long-to-float v1, v1

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-gtz v4, :cond_0

    const-wide/16 p0, 0x168

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getSysCpuTime()Lcom/moba/unityplugin/cpu/SysStat;

    move-result-object p0

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getAppCpuTime()J

    move-result-wide v2

    long-to-float p1, v2

    new-instance v2, Lcom/moba/unityplugin/cpu/CPURate;

    sub-float/2addr p1, v1

    invoke-direct {v2, v0, p0, p1}, Lcom/moba/unityplugin/cpu/CPURate;-><init>(Lcom/moba/unityplugin/cpu/SysStat;Lcom/moba/unityplugin/cpu/SysStat;F)V

    return-object v2
.end method

.method public static getCpuRateOPlus(J)Lcom/moba/unityplugin/cpu/CPURate;
    .locals 5

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getSysCpuTimeOPlus()Lcom/moba/unityplugin/cpu/SysStat;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getAppCpuTime()J

    move-result-wide v1

    long-to-float v1, v1

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-gtz v4, :cond_0

    const-wide/16 p0, 0x258

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getAppCpuTime()J

    move-result-wide p0

    long-to-float p0, p0

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUTools;->getSysCpuTimeOPlus()Lcom/moba/unityplugin/cpu/SysStat;

    move-result-object p1

    new-instance v2, Lcom/moba/unityplugin/cpu/CPURate;

    sub-float/2addr p0, v1

    invoke-direct {v2, v0, p1, p0}, Lcom/moba/unityplugin/cpu/CPURate;-><init>(Lcom/moba/unityplugin/cpu/SysStat;Lcom/moba/unityplugin/cpu/SysStat;F)V

    return-object v2
.end method

.method private static getSysCpuTime()Lcom/moba/unityplugin/cpu/SysStat;
    .locals 9

    new-instance v0, Lcom/moba/unityplugin/cpu/SysStat;

    invoke-direct {v0}, Lcom/moba/unityplugin/cpu/SysStat;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/stat"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    const/16 v4, 0x400

    invoke-direct {v3, v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    const/4 v4, 0x1

    :goto_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    const-string v6, "cpu"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    new-instance v6, Lcom/moba/unityplugin/cpu/Stat;

    invoke-direct {v6}, Lcom/moba/unityplugin/cpu/Stat;-><init>()V

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v7, 0x2

    :try_start_3
    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->usertime:J

    const/4 v7, 0x3

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->nicetime:J

    const/4 v7, 0x4

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->systemtime:J

    const/4 v7, 0x5

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    const/4 v7, 0x6

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->iowaittime:J

    const/4 v7, 0x7

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->irqtime:J

    const/16 v7, 0x8

    aget-object v5, v5, v7

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/moba/unityplugin/cpu/Stat;->softirqtime:J
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    if-eqz v4, :cond_0

    :try_start_4
    invoke-virtual {v0, v6}, Lcom/moba/unityplugin/cpu/SysStat;->setCpu(Lcom/moba/unityplugin/cpu/Stat;)V

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/cpu/SysStat;->setCpuNs(Ljava/util/List;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    :goto_2
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_8

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v1, v3

    goto :goto_3

    :catch_2
    nop

    move-object v1, v3

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_3
    nop

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v2, v1

    :goto_3
    if-eqz v1, :cond_2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_4

    :catch_4
    nop

    :cond_2
    :goto_4
    if-eqz v2, :cond_3

    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    :catch_5
    :cond_3
    throw v0

    :catch_6
    nop

    move-object v2, v1

    :goto_5
    if-eqz v1, :cond_4

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_6

    :catch_7
    nop

    :cond_4
    :goto_6
    if-eqz v2, :cond_5

    goto :goto_2

    :catch_8
    :cond_5
    :goto_7
    return-object v0
.end method

.method private static getSysCpuTimeOPlus()Lcom/moba/unityplugin/cpu/SysStat;
    .locals 17

    const-string v0, "/sys/devices/system/cpu/cpu"

    new-instance v1, Lcom/moba/unityplugin/cpu/SysStat;

    invoke-direct {v1}, Lcom/moba/unityplugin/cpu/SysStat;-><init>()V

    new-instance v2, Lcom/moba/unityplugin/cpu/Stat;

    invoke-direct {v2}, Lcom/moba/unityplugin/cpu/Stat;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/moba/unityplugin/cpu/Stat;->readDataTime:J

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/cpu/SysStat;->setCpu(Lcom/moba/unityplugin/cpu/Stat;)V

    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v1, v3}, Lcom/moba/unityplugin/cpu/SysStat;->setCpuNs(Ljava/util/List;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const/16 v9, 0x64

    if-ge v6, v9, :cond_6

    :try_start_0
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_0

    goto/16 :goto_b

    :cond_0
    new-instance v9, Lcom/moba/unityplugin/cpu/Stat;

    invoke-direct {v9}, Lcom/moba/unityplugin/cpu/Stat;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v9, Lcom/moba/unityplugin/cpu/Stat;->readDataTime:J

    const/4 v10, 0x0

    :goto_1
    const/4 v11, 0x5

    if-ge v10, v11, :cond_2

    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "/cpuidle/state"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "/time"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v12, :cond_1

    goto :goto_6

    :cond_1
    :try_start_1
    new-instance v12, Ljava/io/FileReader;

    invoke-direct {v12, v11}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    new-instance v7, Ljava/io/BufferedReader;

    const/16 v11, 0x80

    invoke-direct {v7, v12, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    const-wide/16 v15, 0x3e8

    div-long/2addr v13, v15

    iget-wide v4, v9, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    add-long/2addr v4, v13

    iput-wide v4, v9, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    iget-wide v4, v2, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    add-long/2addr v4, v13

    iput-wide v4, v2, Lcom/moba/unityplugin/cpu/Stat;->idletime:J
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catch_0
    :try_start_5
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    invoke-virtual {v12}, Ljava/io/FileReader;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x0

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v7, v12

    const/4 v5, 0x0

    goto :goto_7

    :catch_1
    move-object v7, v12

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v5, v7

    goto :goto_3

    :catch_2
    move-object v8, v7

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v5, v8

    :goto_3
    move-object v7, v12

    goto :goto_7

    :catch_3
    :goto_4
    move-object v7, v12

    :catch_4
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    :goto_6
    :try_start_7
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :catchall_3
    move-exception v0

    move-object v5, v8

    :goto_7
    if-eqz v5, :cond_3

    :try_start_8
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_8

    :catch_5
    nop

    :cond_3
    :goto_8
    if-eqz v7, :cond_4

    :try_start_9
    invoke-virtual {v7}, Ljava/io/FileReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    :catch_6
    :cond_4
    throw v0

    :catch_7
    nop

    if-eqz v8, :cond_5

    :try_start_a
    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_9

    :catch_8
    nop

    :cond_5
    :goto_9
    if-eqz v7, :cond_8

    :goto_a
    :try_start_b
    invoke-virtual {v7}, Ljava/io/FileReader;->close()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a

    goto :goto_d

    :cond_6
    :goto_b
    if-eqz v8, :cond_7

    :try_start_c
    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    goto :goto_c

    :catch_9
    nop

    :cond_7
    :goto_c
    if-eqz v7, :cond_8

    goto :goto_a

    :catch_a
    :cond_8
    :goto_d
    return-object v1
.end method
