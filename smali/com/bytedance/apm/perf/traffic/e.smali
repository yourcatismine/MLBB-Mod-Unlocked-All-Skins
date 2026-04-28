.class public Lcom/bytedance/apm/perf/traffic/e;
.super Ljava/lang/Object;
.source "NewTrafficStatisticsImpl.java"

# interfaces
.implements Lcom/bytedance/apm/perf/traffic/c;


# static fields
.field public static final NETSTATS_UID_BUCKET_DURATION:Ljava/lang/String; = "netstats_uid_bucket_duration"

.field private static final k:J = 0x36ee80L

.field private static final l:J = 0x3e8L

.field private static final m:J = 0x400L

.field private static final n:Ljava/lang/String; = "NewTrafficStatisticsImp"


# instance fields
.field private a:J

.field private b:J

.field private c:J

.field private d:J

.field private e:J

.field private f:J

.field private g:J

.field private h:Z

.field private i:Landroid/app/usage/NetworkStatsManager;

.field private j:J

.field private o:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->a:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->b:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->c:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->d:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->e:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->f:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->g:J

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/bytedance/apm/perf/traffic/e;->h:Z

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->j:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/e;->o:I

    return-void
.end method

.method private a(Landroid/content/Context;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/perf/traffic/e;->o:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    iput p1, p0, Lcom/bytedance/apm/perf/traffic/e;->o:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    iget p1, p0, Lcom/bytedance/apm/perf/traffic/e;->o:I

    return p1
.end method

.method private a(JJI)J
    .locals 13

    move-object v1, p0

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v0, v1, Lcom/bytedance/apm/perf/traffic/e;->i:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_0

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "netstats"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, v1, Lcom/bytedance/apm/perf/traffic/e;->i:Landroid/app/usage/NetworkStatsManager;

    :cond_0
    iget-object v0, v1, Lcom/bytedance/apm/perf/traffic/e;->i:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_1

    const-wide/16 v2, -0x1

    return-wide v2

    :cond_1
    new-instance v3, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v3}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    const-wide/16 v4, 0x0

    :try_start_0
    iget-object v6, v1, Lcom/bytedance/apm/perf/traffic/e;->i:Landroid/app/usage/NetworkStatsManager;

    const/4 v8, 0x0

    move/from16 v7, p5

    move-wide v9, p1

    move-wide/from16 v11, p3

    invoke-virtual/range {v6 .. v12}, Landroid/app/usage/NetworkStatsManager;->querySummary(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    move-wide v6, v4

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v0, v3}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getUid()I

    move-result v8

    invoke-direct {p0, v2}, Lcom/bytedance/apm/perf/traffic/e;->a(Landroid/content/Context;)I

    move-result v9

    if-ne v9, v8, :cond_2

    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v8

    add-long/2addr v4, v8

    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v8

    add-long/2addr v6, v8

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats;->close()V

    :cond_4
    add-long/2addr v4, v6

    return-wide v4
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/e;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->j:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/e;->g:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/traffic/e;JJI)J
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide p0

    return-wide p0
.end method

.method private a()V
    .locals 19

    move-object/from16 v6, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v1, v6, Lcom/bytedance/apm/perf/traffic/e;->g:J

    sub-long v3, v7, v1

    const-wide/16 v9, 0x3e8

    cmp-long v0, v3, v9

    if-gez v0, :cond_0

    return-void

    :cond_0
    iget-wide v3, v6, Lcom/bytedance/apm/perf/traffic/e;->j:J

    rem-long v9, v7, v3

    sub-long v9, v7, v9

    add-long v11, v9, v3

    cmp-long v0, v1, v9

    if-ltz v0, :cond_1

    cmp-long v0, v7, v11

    if-gtz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-wide v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    iget-wide v2, v6, Lcom/bytedance/apm/perf/traffic/e;->b:J

    sub-long v9, v0, v2

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->b:J

    iget-wide v1, v6, Lcom/bytedance/apm/perf/traffic/e;->g:J

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-wide v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    iget-wide v2, v6, Lcom/bytedance/apm/perf/traffic/e;->a:J

    sub-long v2, v0, v2

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->a:J

    goto :goto_3

    :cond_2
    cmp-long v0, v1, v9

    if-gez v0, :cond_5

    sub-long v11, v9, v3

    const-wide/16 v0, 0x1

    sub-long v13, v9, v0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-wide v1, v11

    move-wide v3, v13

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    iget-wide v2, v6, Lcom/bytedance/apm/perf/traffic/e;->b:J

    sub-long v15, v0, v2

    move-object/from16 v0, p0

    move-wide v1, v9

    move-wide v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    const-wide/16 v17, 0x400

    cmp-long v2, v15, v17

    if-gez v2, :cond_3

    move-wide v15, v0

    goto :goto_1

    :cond_3
    add-long/2addr v15, v0

    :goto_1
    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->b:J

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-wide v1, v11

    move-wide v3, v13

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    iget-wide v2, v6, Lcom/bytedance/apm/perf/traffic/e;->a:J

    sub-long v11, v0, v2

    move-object/from16 v0, p0

    move-wide v1, v9

    move-wide v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/traffic/e;->a(JJI)J

    move-result-wide v0

    cmp-long v2, v11, v17

    if-gez v2, :cond_4

    move-wide v2, v0

    goto :goto_2

    :cond_4
    add-long/2addr v11, v0

    move-wide v2, v11

    :goto_2
    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->a:J

    move-wide v9, v15

    goto :goto_3

    :cond_5
    const-wide/16 v9, 0x0

    move-wide v2, v9

    :goto_3
    iget-boolean v0, v6, Lcom/bytedance/apm/perf/traffic/e;->h:Z

    if-eqz v0, :cond_6

    iget-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->f:J

    add-long/2addr v0, v9

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->f:J

    iget-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->e:J

    add-long/2addr v0, v2

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->e:J

    goto :goto_4

    :cond_6
    iget-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->d:J

    add-long/2addr v0, v9

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->d:J

    iget-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->c:J

    add-long/2addr v0, v2

    iput-wide v0, v6, Lcom/bytedance/apm/perf/traffic/e;->c:J

    :goto_4
    iput-wide v7, v6, Lcom/bytedance/apm/perf/traffic/e;->g:J

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/traffic/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/e;->a:J

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/traffic/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/traffic/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/traffic/e;->b:J

    return-wide p1
.end method


# virtual methods
.method public getBackBytes()J
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->d:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/e;->c:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getFrontBytes()J
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->f:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/e;->e:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getMobileBackBytes()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->d:J

    return-wide v0
.end method

.method public getMobileBytes()J
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->d:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/e;->f:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getMobileFrontBytes()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->f:J

    return-wide v0
.end method

.method public getTotalBytes()J
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/e;->getMobileBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/traffic/e;->getWifiBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWifiBackBytes()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->c:J

    return-wide v0
.end method

.method public getWifiBytes()J
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->c:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/e;->e:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWifiFrontBytes()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/e;->a()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->e:J

    return-wide v0
.end method

.method public init()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    const-wide/32 v1, 0x36ee80

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "netstats_uid_bucket_duration"

    invoke-static {v0, v3, v1, v2}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/e;->j:J

    goto :goto_0

    :cond_0
    iput-wide v1, p0, Lcom/bytedance/apm/perf/traffic/e;->j:J

    :goto_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/e$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/perf/traffic/e$1;-><init>(Lcom/bytedance/apm/perf/traffic/e;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStatusChange(Z)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/traffic/e$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/perf/traffic/e$2;-><init>(Lcom/bytedance/apm/perf/traffic/e;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/traffic/e;->h:Z

    return-void
.end method
