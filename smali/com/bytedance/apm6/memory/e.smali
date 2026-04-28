.class Lcom/bytedance/apm6/memory/e;
.super Ljava/lang/Object;
.source "MemoryStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/memory/e$a;
    }
.end annotation


# instance fields
.field private a:J

.field private b:J

.field private c:J

.field private d:J


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(J)D
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(J)V

    new-instance p1, Ljava/math/BigDecimal;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v1

    invoke-direct {p1, v1, v2}, Ljava/math/BigDecimal;-><init>(J)V

    const/4 p2, 0x4

    invoke-virtual {v0, p1, p2, p2}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    return-wide p1

    :cond_0
    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    return-wide p1
.end method

.method private a(Landroid/os/Debug$MemoryInfo;)J
    .locals 4

    iget p1, p1, Landroid/os/Debug$MemoryInfo;->dalvikPss:I

    int-to-long v0, p1

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    return-wide v0
.end method

.method private b()J
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    const-string v0, "art.gc.gc-count"

    invoke-static {v0}, Landroid/os/Debug;->getRuntimeStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/e;->a:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm6/memory/e;->a:J

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "gcCount:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-Memory"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-wide v2
.end method

.method private b(Landroid/os/Debug$MemoryInfo;)J
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_0

    return-wide v2

    :cond_0
    const-string v0, "summary.graphics"

    invoke-virtual {p1, v0}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, p1

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    return-wide v0

    :catch_0
    move-exception p1

    const-string v0, "APM-Memory"

    const-string v1, "getGraphics"

    invoke-static {v0, v1, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-wide v2
.end method

.method private c()J
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    const-string v0, "art.gc.gc-time"

    invoke-static {v0}, Landroid/os/Debug;->getRuntimeStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/e;->b:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm6/memory/e;->b:J

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gcTime:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/bytedance/apm6/memory/e;->b:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-Memory"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-wide v2
.end method

.method private d()J
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    const-string v0, "art.gc.blocking-gc-count"

    invoke-static {v0}, Landroid/os/Debug;->getRuntimeStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/e;->c:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm6/memory/e;->c:J

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "blockingGcCount:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/bytedance/apm6/memory/e;->c:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-Memory"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-wide v2
.end method

.method private e()J
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    const-string v0, "art.gc.blocking-gc-time"

    invoke-static {v0}, Landroid/os/Debug;->getRuntimeStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/e;->d:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm6/memory/e;->d:J

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "blockingGcTime:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/bytedance/apm6/memory/e;->d:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-Memory"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-wide v2
.end method

.method private f()J
    .locals 5

    invoke-static {}, Lcom/bytedance/apm6/memory/f;->a()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public static getInstance()Lcom/bytedance/apm6/memory/e;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/memory/e$a;->a()Lcom/bytedance/apm6/memory/e;

    move-result-object v0

    return-object v0
.end method

.method public static getMemoryInfo()Landroid/os/Debug$MemoryInfo;
    .locals 5

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v2, "activity"

    invoke-virtual {v0, v2}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x1

    new-array v2, v2, [I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object v0

    aget-object v0, v0, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method


# virtual methods
.method a(Lcom/bytedance/apm6/memory/config/a;)Lcom/bytedance/apm6/memory/monitorable/a;
    .locals 32

    move-object/from16 v0, p0

    invoke-static {}, Lcom/bytedance/apm6/memory/e;->getMemoryInfo()Landroid/os/Debug$MemoryInfo;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    invoke-direct {v0, v1}, Lcom/bytedance/apm6/memory/e;->a(Landroid/os/Debug$MemoryInfo;)J

    move-result-wide v19

    const-wide/16 v3, 0x0

    cmp-long v5, v19, v3

    if-gez v5, :cond_1

    return-object v2

    :cond_1
    const-class v2, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v2}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v5

    sub-long v13, v3, v5

    invoke-direct {v0, v13, v14}, Lcom/bytedance/apm6/memory/e;->a(J)D

    move-result-wide v25

    new-instance v29, Lcom/bytedance/apm6/memory/monitorable/a;

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/memory/e;->b()J

    move-result-wide v4

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/memory/e;->c()J

    move-result-wide v6

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/memory/e;->d()J

    move-result-wide v8

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/memory/e;->e()J

    move-result-wide v10

    invoke-interface {v2}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/lit8 v12, v2, 0x1

    iget v2, v1, Landroid/os/Debug$MemoryInfo;->nativePss:I

    move-wide v15, v4

    int-to-long v3, v2

    const-wide/16 v17, 0x400

    mul-long v21, v3, v17

    invoke-virtual {v1}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v2

    int-to-long v2, v2

    mul-long v17, v17, v2

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/memory/e;->b(Landroid/os/Debug$MemoryInfo;)J

    move-result-wide v1

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/memory/e;->f()J

    move-result-wide v23

    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/apm6/memory/config/a;->memoryTopCheckThreshold()D

    move-result-wide v3

    cmpl-double v27, v25, v3

    if-lez v27, :cond_2

    const/16 v27, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/16 v27, 0x0

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/apm6/memory/config/a;->isRealTimeMemEnable()Z

    move-result v28

    move-object/from16 v3, v29

    move-wide v4, v15

    move-wide/from16 v30, v13

    move-wide/from16 v13, v21

    move-wide/from16 v15, v17

    move-wide/from16 v17, v30

    move-wide/from16 v21, v1

    invoke-direct/range {v3 .. v28}, Lcom/bytedance/apm6/memory/monitorable/a;-><init>(JJJJZJJJJJJDZZ)V

    return-object v29
.end method

.method a()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/e;->b()J

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/e;->c()J

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/e;->d()J

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/e;->e()J

    return-void
.end method
