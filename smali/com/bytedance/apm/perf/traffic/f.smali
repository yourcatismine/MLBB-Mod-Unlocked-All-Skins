.class public Lcom/bytedance/apm/perf/traffic/f;
.super Ljava/lang/Object;
.source "OldTrafficStatisticsImpl.java"

# interfaces
.implements Lcom/bytedance/apm/perf/traffic/c;


# instance fields
.field private a:Ljava/io/File;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/f;->c:J

    return-void
.end method

.method private a()V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/f;->a:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/f;->c:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/f;->c:J

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    iget-object v5, p0, Lcom/bytedance/apm/perf/traffic/f;->a:Ljava/io/File;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v5, "utf-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    if-ltz v0, :cond_2

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_2
    invoke-static {v2}, Lcom/bytedance/monitor/util/c;->safeClose(Ljava/io/Closeable;)V

    return-void

    :catchall_2
    move-exception v0

    invoke-static {v2}, Lcom/bytedance/monitor/util/c;->safeClose(Ljava/io/Closeable;)V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public getBackBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getMobileBackBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getWifiBackBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getFrontBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getMobileFrontBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getWifiFrontBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getMobileBackBytes()J
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/perf/traffic/f;->a()V

    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-static {v2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v1, -0x1

    return-wide v1

    :cond_0
    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move-wide v7, v5

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x3

    :try_start_0
    aget-object v11, v9, v10

    const-string v12, "uid_tag_int"

    invoke-static {v11, v12}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_0

    :cond_2
    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    if-ne v1, v10, :cond_1

    const/4 v10, 0x5

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v12, 0x7

    aget-object v12, v9, v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    const/4 v14, 0x4

    aget-object v14, v9, v14

    invoke-static {v14}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v16, v14, v3

    if-nez v16, :cond_1

    const/4 v14, 0x1

    aget-object v9, v9, v14

    const-string v14, "rmnet_data"

    invoke-virtual {v9, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v9, :cond_1

    add-long/2addr v7, v12

    add-long/2addr v5, v10

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_3
    add-long/2addr v5, v7

    return-wide v5
.end method

.method public getMobileBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getMobileBackBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getMobileFrontBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getMobileFrontBytes()J
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/perf/traffic/f;->a()V

    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-static {v2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v1, -0x1

    return-wide v1

    :cond_0
    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    :try_start_0
    aget-object v9, v7, v8

    const-string v10, "uid_tag_int"

    invoke-static {v9, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_0

    :cond_2
    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-ne v1, v8, :cond_1

    const/4 v8, 0x5

    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const/4 v10, 0x7

    aget-object v10, v7, v10

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v12, 0x4

    aget-object v12, v7, v12

    invoke-static {v12}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const-wide/16 v14, 0x1

    cmp-long v16, v12, v14

    if-nez v16, :cond_1

    const/4 v12, 0x1

    aget-object v7, v7, v12

    const-string v12, "rmnet_data"

    invoke-virtual {v7, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_1

    add-long/2addr v5, v10

    add-long/2addr v3, v8

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_3
    add-long/2addr v3, v5

    return-wide v3
.end method

.method public getTotalBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getMobileBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getWifiBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWifiBackBytes()J
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/perf/traffic/f;->a()V

    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-static {v2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v1, -0x1

    return-wide v1

    :cond_0
    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move-wide v7, v5

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x3

    :try_start_0
    aget-object v11, v9, v10

    const-string v12, "uid_tag_int"

    invoke-static {v11, v12}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_0

    :cond_2
    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    if-ne v1, v10, :cond_1

    const/4 v10, 0x5

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v12, 0x7

    aget-object v12, v9, v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    const/4 v14, 0x4

    aget-object v14, v9, v14

    invoke-static {v14}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v16, v14, v3

    if-nez v16, :cond_1

    const/4 v14, 0x1

    aget-object v9, v9, v14

    const-string/jumbo v14, "wlan"

    invoke-virtual {v9, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v9, :cond_1

    add-long/2addr v7, v12

    add-long/2addr v5, v10

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_3
    add-long/2addr v5, v7

    return-wide v5
.end method

.method public getWifiBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getWifiBackBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/f;->getWifiFrontBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWifiFrontBytes()J
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/perf/traffic/f;->a()V

    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-static {v2}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v1, -0x1

    return-wide v1

    :cond_0
    iget-object v2, v0, Lcom/bytedance/apm/perf/traffic/f;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    :try_start_0
    aget-object v9, v7, v8

    const-string v10, "uid_tag_int"

    invoke-static {v9, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_0

    :cond_2
    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-ne v1, v8, :cond_1

    const/4 v8, 0x5

    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const/4 v10, 0x7

    aget-object v10, v7, v10

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v12, 0x4

    aget-object v12, v7, v12

    invoke-static {v12}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const-wide/16 v14, 0x1

    cmp-long v16, v12, v14

    if-nez v16, :cond_1

    const/4 v12, 0x1

    aget-object v7, v7, v12

    const-string/jumbo v12, "wlan"

    invoke-virtual {v7, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_1

    add-long/2addr v5, v10

    add-long/2addr v3, v8

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_3
    add-long/2addr v3, v5

    return-wide v3
.end method

.method public init()V
    .locals 2

    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/net/xt_qtaguid/stats"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/f;->a:Ljava/io/File;

    return-void
.end method

.method public onStatusChange(Z)V
    .locals 0

    return-void
.end method
