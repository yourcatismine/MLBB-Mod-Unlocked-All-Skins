.class public Lcom/bytedance/crash/runtime/g;
.super Ljava/lang/Object;
.source "CrashTimes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/g$a;
    }
.end annotation


# static fields
.field public static final CRASH_DEFAULT_MD5:Ljava/lang/String; = "default"

.field public static final EXCEPTION_ALL:Ljava/lang/String; = "exception"

.field private static final a:Ljava/lang/String; = "all"

.field private static i:Lcom/bytedance/crash/runtime/g; = null

.field private static j:Z = false

.field private static k:Lcom/bytedance/crash/runtime/g$a; = null

.field private static final l:I = 0x5

.field private static final m:Ljava/lang/String; = "deleted"


# instance fields
.field private final b:Landroid/content/Context;

.field private c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/runtime/g$a;

    invoke-direct {v0}, Lcom/bytedance/crash/runtime/g$a;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/g;->k:Lcom/bytedance/crash/runtime/g$a;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x32

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->d:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->e:I

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->f:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    const/4 v0, 0x5

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->h:I

    iput-object p1, p0, Lcom/bytedance/crash/runtime/g;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/g;->b()Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/g;->c:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/g;->a()V

    new-instance p1, Lcom/bytedance/crash/runtime/g$1;

    invoke-direct {p1, p0}, Lcom/bytedance/crash/runtime/g$1;-><init>(Lcom/bytedance/crash/runtime/g;)V

    invoke-static {p1}, Lcom/bytedance/crash/runtime/b;->registerConfigRefreshListener(Lcom/bytedance/crash/runtime/b$a;)V

    return-void
.end method

.method private a()V
    .locals 4

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->d:I

    const-string v1, "crash_limit_issue"

    const-string v2, "custom_event_settings"

    const-string v3, "npth_simple_setting"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->d:I

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->e:I

    const-string v1, "crash_limit_all"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->e:I

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->f:I

    const-string v1, "crash_limit_exception"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->f:I

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->h:I

    const-string v1, "crash_limit_exception_md5"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->h:I

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    const-string v1, "crash_limit_exception_stack"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/g;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/g;->a()V

    return-void
.end method

.method private a(Ljava/io/File;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/g;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getCrashTimesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    array-length v1, p1

    const/4 v2, 0x5

    if-le v1, v2, :cond_1

    invoke-static {p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_1
    return-void
.end method

.method private static a(Z)Z
    .locals 2

    if-nez p0, :cond_0

    sget-boolean v0, Lcom/bytedance/crash/runtime/g;->j:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/runtime/g;->j:Z

    sget-object v0, Lcom/bytedance/crash/runtime/g;->k:Lcom/bytedance/crash/runtime/g$a;

    const-string v1, "exception"

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/g$a;->a(Lcom/bytedance/crash/runtime/g$a;Ljava/lang/String;)V

    :cond_0
    return p0
.end method

.method private b()Ljava/util/HashMap;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/g;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getCurrentCrashTimesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "time"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v1

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v6, v8

    const-wide/32 v8, 0x5265c00

    cmp-long v10, v6, v8

    if-lez v10, :cond_1

    invoke-direct {p0, v0}, Lcom/bytedance/crash/runtime/g;->a(Ljava/io/File;)V

    return-object v1

    :cond_1
    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3

    const-string v6, ""

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    aget-object v7, v6, v5

    aget-object v6, v6, v3

    invoke-static {v6}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v1, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :catch_0
    :cond_3
    return-object v1
.end method

.method public static get()Lcom/bytedance/crash/runtime/g;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/g;->i:Lcom/bytedance/crash/runtime/g;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/runtime/g;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/crash/runtime/g;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/bytedance/crash/runtime/g;->i:Lcom/bytedance/crash/runtime/g;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/g;->i:Lcom/bytedance/crash/runtime/g;

    return-object v0
.end method

.method public static isDuplicated(Ljava/io/File;)Z
    .locals 2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "deleted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static markDuplicated(Ljava/io/File;)V
    .locals 5

    const-string v0, "deleted"

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static setOnExceptionLimitListener(Lcom/bytedance/crash/runtime/g$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/runtime/g;->k:Lcom/bytedance/crash/runtime/g$a;

    return-void
.end method


# virtual methods
.method public canUpload(Ljava/lang/String;)Z
    .locals 7

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->d:I

    int-to-long v5, v0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string v1, "all"

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    iget p1, p0, Lcom/bytedance/crash/runtime/g;->d:I

    int-to-long v5, p1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public declared-synchronized canUpload(Ljava/lang/String;JZJ)Z
    .locals 1

    monitor-enter p0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "default"

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/g;->c:Ljava/util/HashMap;

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 p2, 0x0

    :goto_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/bytedance/crash/util/z;->mapPutOrIncrease(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p3, p1, p5

    if-gez p3, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public checkEnableExceptionAfterSampled(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    invoke-static {}, Lcom/bytedance/crash/entity/e;->exceptionNoLimit()Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    int-to-long v6, v0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->h:I

    int-to-long v6, v0

    move-object v1, p0

    move-object v2, p2

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v2, "exception"

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->f:I

    int-to-long v6, v0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    int-to-long v5, v0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    invoke-static {p1}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    if-eqz p2, :cond_3

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    iget p1, p0, Lcom/bytedance/crash/runtime/g;->h:I

    int-to-long v5, p1

    move-object v0, p0

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    invoke-static {p1}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    :cond_3
    const-string v1, "exception"

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    iget p1, p0, Lcom/bytedance/crash/runtime/g;->f:I

    int-to-long v5, p1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    invoke-static {p1}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    const/4 p1, 0x1

    return p1
.end method

.method public checkEnableExceptionBeforeEnqueue()Z
    .locals 8

    invoke-static {}, Lcom/bytedance/crash/entity/e;->exceptionNoLimit()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v2, "exception"

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->f:I

    int-to-long v6, v0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public checkEnableExceptionBeforeSampled(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    invoke-static {}, Lcom/bytedance/crash/entity/e;->exceptionNoLimit()Z

    move-result v0

    if-nez v0, :cond_1

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget v0, p0, Lcom/bytedance/crash/runtime/g;->g:I

    int-to-long v6, v0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    invoke-static {p1}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_1

    const-wide/16 v2, 0x1

    const/4 v4, 0x0

    iget p1, p0, Lcom/bytedance/crash/runtime/g;->h:I

    int-to-long v5, p1

    move-object v0, p0

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;JZJ)Z

    move-result p1

    invoke-static {p1}, Lcom/bytedance/crash/runtime/g;->a(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public writeCrashTimesFile()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/crash/runtime/g;->c:Ljava/util/HashMap;

    const-string v1, "time"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-nez v2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "err times, no time"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x20

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    :try_start_0
    iget-object v4, p0, Lcom/bytedance/crash/runtime/g;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getCurrentCrashTimesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v4, v3, v5}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method
