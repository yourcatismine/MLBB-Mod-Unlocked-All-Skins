.class public Lcom/bytedance/apm/util/al;
.super Ljava/lang/Object;
.source "TrafficUtils.java"


# static fields
.field private static final a:I = 0x0

.field private static volatile b:Ljava/lang/String; = null

.field private static volatile c:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)I
    .locals 2

    sget v0, Lcom/bytedance/apm/util/al;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x80

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    sput p0, Lcom/bytedance/apm/util/al;->c:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    sget p0, Lcom/bytedance/apm/util/al;->c:I

    return p0
.end method

.method private static a(ILjava/util/List;)Lcom/bytedance/apm/entity/j;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/entity/j;"
        }
    .end annotation

    new-instance v0, Lcom/bytedance/apm/entity/j;

    invoke-direct {v0}, Lcom/bytedance/apm/entity/j;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v2, v24

    check-cast v2, Ljava/lang/String;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    move-object/from16 p1, v1

    :try_start_0
    aget-object v1, v2, v3

    const-string v3, "uid_tag_int"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v1, 0x3

    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    move/from16 v3, p0

    if-ne v3, v1, :cond_5

    const/4 v1, 0x5

    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v27

    const/4 v1, 0x7

    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v29

    const/4 v1, 0x4

    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v31
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string/jumbo v1, "wlan"

    const-string v3, "rmnet_data"

    const/16 v24, 0x1

    const-wide/16 v25, 0x0

    cmp-long v33, v31, v25

    if-nez v33, :cond_2

    add-long v31, v27, v29

    move-wide/from16 v33, v12

    move-wide/from16 v12, v22

    add-long v22, v12, v31

    :try_start_1
    aget-object v12, v2, v24

    invoke-virtual {v12, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-long v6, v6, v29

    add-long v4, v4, v27

    goto/16 :goto_4

    :cond_1
    aget-object v2, v2, v24

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v1, :cond_6

    add-long v10, v10, v29

    add-long v8, v8, v27

    goto/16 :goto_4

    :catch_0
    nop

    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    goto :goto_2

    :cond_2
    move-wide/from16 v33, v12

    move-wide/from16 v12, v22

    add-long v22, v27, v29

    move-wide/from16 v31, v12

    move-wide/from16 v12, v20

    add-long v20, v12, v22

    :try_start_2
    aget-object v12, v2, v24

    invoke-virtual {v12, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    add-long v14, v14, v29

    add-long v12, v33, v27

    move-wide/from16 v22, v31

    goto :goto_5

    :cond_3
    aget-object v2, v2, v24

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    if-eqz v1, :cond_4

    move-wide/from16 v2, v18

    add-long v18, v2, v29

    move-wide/from16 v12, v16

    add-long v16, v12, v27

    goto :goto_1

    :cond_4
    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    :goto_1
    move-wide/from16 v22, v31

    goto :goto_4

    :catch_1
    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    nop

    move-wide/from16 v22, v31

    goto :goto_2

    :cond_5
    move-wide/from16 v33, v12

    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    move-wide/from16 v16, v20

    move-wide/from16 v31, v22

    const-wide/16 v25, 0x0

    goto :goto_3

    :catch_2
    move-wide/from16 v33, v12

    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    move-wide/from16 v16, v20

    move-wide/from16 v31, v22

    const-wide/16 v25, 0x0

    nop

    :goto_2
    move-wide/from16 v18, v2

    :goto_3
    move-wide/from16 v16, v12

    :cond_6
    :goto_4
    move-wide/from16 v12, v33

    :goto_5
    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_7
    move-wide/from16 v33, v12

    move-wide/from16 v12, v16

    move-wide/from16 v2, v18

    move-wide/from16 v16, v20

    move-wide/from16 v31, v22

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/apm/entity/j;->setBackMobileRecBytes(J)V

    invoke-virtual {v0, v6, v7}, Lcom/bytedance/apm/entity/j;->setBackMobileSendBytes(J)V

    invoke-virtual {v0, v8, v9}, Lcom/bytedance/apm/entity/j;->setBackWifiRecBytes(J)V

    invoke-virtual {v0, v10, v11}, Lcom/bytedance/apm/entity/j;->setBackWifiSendBytes(J)V

    move-wide/from16 v4, v33

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/apm/entity/j;->setFrontMobileRecBytes(J)V

    invoke-virtual {v0, v14, v15}, Lcom/bytedance/apm/entity/j;->setFrontMobileSendBytes(J)V

    invoke-virtual {v0, v12, v13}, Lcom/bytedance/apm/entity/j;->setFrontWifiRecBytes(J)V

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/apm/entity/j;->setFrontWifiSendBytes(J)V

    move-wide/from16 v2, v16

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/apm/entity/j;->setFrontTotalBytes(J)V

    move-wide/from16 v2, v31

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/apm/entity/j;->setBackTotalBytes(J)V

    return-object v0
.end method

.method static a(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_1

    :cond_2
    :goto_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_1
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    if-ltz v2, :cond_3

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    invoke-static {v3}, Lcom/bytedance/monitor/util/c;->safeClose(Ljava/io/Closeable;)V

    return-object v1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v3, v0

    :goto_2
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-static {v3}, Lcom/bytedance/monitor/util/c;->safeClose(Ljava/io/Closeable;)V

    return-object v0

    :catchall_2
    move-exception p0

    invoke-static {v3}, Lcom/bytedance/monitor/util/c;->safeClose(Ljava/io/Closeable;)V

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method public static canCheck()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x16

    if-le v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getNetStats(Landroid/content/Context;JJ)J
    .locals 8

    const/4 v5, 0x1

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/util/al;->getNetStats(Landroid/content/Context;JJI)J

    move-result-wide v0

    const/4 v7, 0x0

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-static/range {v2 .. v7}, Lcom/bytedance/apm/util/al;->getNetStats(Landroid/content/Context;JJI)J

    move-result-wide p0

    add-long/2addr v0, p0

    return-wide v0
.end method

.method public static getNetStats(Landroid/content/Context;JJI)J
    .locals 10

    invoke-static {}, Lcom/bytedance/apm/util/al;->canCheck()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "netstats"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/app/usage/NetworkStatsManager;

    if-nez v3, :cond_1

    return-wide v1

    :cond_1
    new-instance v0, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v0}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    const/4 v5, 0x0

    move v4, p5

    move-wide v6, p1

    move-wide v8, p3

    :try_start_0
    invoke-virtual/range {v3 .. v9}, Landroid/app/usage/NetworkStatsManager;->querySummary(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-wide p2, v1

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-virtual {p1, v0}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getUid()I

    move-result p4

    invoke-static {p0}, Lcom/bytedance/apm/util/al;->a(Landroid/content/Context;)I

    move-result p5

    if-ne p5, p4, :cond_2

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide p4

    add-long/2addr v1, p4

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide p4

    add-long/2addr p2, p4

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/app/usage/NetworkStats;->close()V

    :cond_4
    add-long/2addr v1, p2

    return-wide v1
.end method

.method public static getTrafficBytes()Lcom/bytedance/apm/entity/j;
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return-object v2

    :cond_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    new-instance v1, Ljava/io/File;

    const-string v3, "/proc/net/xt_qtaguid/stats"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, "utf-8"

    invoke-static {v1, v3}, Lcom/bytedance/apm/util/al;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    invoke-static {v0, v1}, Lcom/bytedance/apm/util/al;->a(ILjava/util/List;)Lcom/bytedance/apm/entity/j;

    move-result-object v0

    return-object v0
.end method
