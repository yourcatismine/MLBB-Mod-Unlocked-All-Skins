.class public Lcom/bytedance/apm/util/g;
.super Ljava/lang/Object;
.source "DeviceInfoUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/util/g$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "unknown"

.field private static final b:I = -0x1

.field private static final c:J = 0x240c8400L

.field private static final d:J = 0x20000000L

.field private static final e:J = 0x100000L

.field private static final f:J = 0x40000000L

.field private static final g:Ljava/lang/String; = "jemalloc"

.field private static final h:Ljava/lang/String; = "dlmalloc"


# instance fields
.field private A:J

.field private B:J

.field private C:D

.field private D:Z

.field private E:Z

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Ljava/lang/String;

.field private m:I

.field private n:I

.field private o:J

.field private p:Z

.field private q:J

.field private r:J

.field private s:Ljava/lang/String;

.field private t:Z

.field private u:J

.field private v:J

.field private w:D

.field private x:J

.field private y:J

.field private z:D


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->a()V

    invoke-static {}, Lcom/bytedance/apm/c;->isDeviceInfoOnPerfDataEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->b()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/util/g$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;-><init>()V

    return-void
.end method

.method private a(JJ)D
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-nez v2, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_0
    long-to-double p1, p1

    long-to-double p3, p3

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, p3

    const-wide/high16 p3, 0x4059000000000000L    # 100.0

    mul-double p1, p1, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, p3

    return-wide p1
.end method

.method private a(J)J
    .locals 2

    const-wide/32 v0, 0x40000000

    div-long/2addr p1, v0

    return-wide p1
.end method

.method private a()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/util/ai;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/Throwable;

    const-string v1, "Don\'t use DeviceInfoUtil on main thread."

    invoke-direct {v0, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/util/g$1;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm/util/g$1;-><init>(Lcom/bytedance/apm/util/g;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private b()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->c()V

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->f()V

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->i()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private c()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    const-string v1, "arm64"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput-boolean v2, p0, Lcom/bytedance/apm/util/g;->j:Z

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v1, v3, :cond_2

    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v1, v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    :goto_0
    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v3, v3

    sub-int/2addr v3, v2

    if-eq v1, v3, :cond_1

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "64"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-boolean v2, p0, Lcom/bytedance/apm/util/g;->k:Z

    :cond_4
    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->d()V

    return-void
.end method

.method private d()V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    const-string v1, "sp_cpu_model"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/internal/c;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sp_cpu_core_num"

    invoke-virtual {v0, v3}, Lcom/bytedance/apm/internal/c;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    iput-object v2, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    iput v4, p0, Lcom/bytedance/apm/util/g;->m:I

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->e()V

    iget-object v2, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "unknown"

    iput-object v2, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/internal/c;->saveAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm/util/g;->m:I

    invoke-virtual {v0, v3, v1}, Lcom/bytedance/apm/internal/c;->saveAsync(Ljava/lang/String;I)V

    return-void
.end method

.method private e()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/cpuinfo"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    goto :goto_0

    :cond_1
    aget-object v5, v4, v1

    const-string v6, "Hardware"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    aget-object v4, v4, v1

    const-string v5, "processor"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catch_0
    nop

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_1
    nop

    move-object v1, v0

    move-object v0, v2

    goto :goto_2

    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    :goto_1
    if-eqz v2, :cond_4

    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    :cond_4
    throw v0

    :catch_3
    nop

    move-object v1, v0

    const/4 v3, 0x0

    :goto_2
    if-eqz v0, :cond_5

    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_3

    :catch_4
    nop

    :cond_5
    :goto_3
    move-object v0, v1

    :goto_4
    iput-object v0, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    iput v3, p0, Lcom/bytedance/apm/util/g;->m:I

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/bytedance/apm/util/ad;->isHwDevice()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    :cond_6
    return-void
.end method

.method private f()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v2, 0x20000000

    div-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lcom/bytedance/apm/util/g;->n:I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    const-string v0, "dlmalloc"

    iput-object v0, p0, Lcom/bytedance/apm/util/g;->s:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    const-string v0, "jemalloc"

    iput-object v0, p0, Lcom/bytedance/apm/util/g;->s:Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    const-string v1, "sp_malloc_impl"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/internal/c;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/apm/internal/c;->saveAsync(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iput-object v0, p0, Lcom/bytedance/apm/util/g;->s:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private g()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/io/File;

    const-string v1, "/system/lib/libc.so"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "unknown"

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    const-string v1, "je_malloc"

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/aa;->hasFuncSymbolInFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "jemalloc"

    goto :goto_0

    :cond_1
    const-string v0, "dlmalloc"
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    return-object v2
.end method

.method public static getInstance()Lcom/bytedance/apm/util/g;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/util/g$a;->a:Lcom/bytedance/apm/util/g;

    return-object v0
.end method

.method private h()V
    .locals 10

    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm/util/g;->o:J

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v6

    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v0

    div-long v8, v4, v2

    iput-wide v8, p0, Lcom/bytedance/apm/util/g;->q:J

    sub-long/2addr v0, v6

    div-long v2, v0, v2

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->r:J

    long-to-float v0, v0

    long-to-float v1, v4

    const v2, 0x3f733333    # 0.95f

    mul-float v1, v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/bytedance/apm/util/g;->p:Z

    return-void
.end method

.method private i()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/util/g;->t:Z

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v0

    new-instance v1, Landroid/os/StatFs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->t:Z

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->v:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v2

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->u:J

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v0

    int-to-long v4, v0

    mul-long v2, v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->v:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v0

    int-to-long v0, v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->u:J

    :goto_0
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->v:J

    iget-wide v2, p0, Lcom/bytedance/apm/util/g;->u:J

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/bytedance/apm/util/g;->a(JJ)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/util/g;->w:D

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Landroid/os/StatFs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->t:Z

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->y:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v2

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->x:J

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v0

    int-to-long v4, v0

    mul-long v2, v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->y:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v0

    int-to-long v0, v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->x:J

    :goto_1
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->y:J

    iget-wide v2, p0, Lcom/bytedance/apm/util/g;->x:J

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/bytedance/apm/util/g;->a(JJ)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/util/g;->z:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    const/4 v0, 0x0

    :goto_2
    const-string v1, "mounted"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/util/g;->D:Z

    if-eqz v0, :cond_3

    :try_start_2
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    new-instance v1, Landroid/os/StatFs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->t:Z

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->B:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v2

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->A:J

    goto :goto_3

    :cond_2
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v0

    int-to-long v4, v0

    mul-long v2, v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->B:J

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v0

    int-to-long v0, v0

    mul-long v2, v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/util/g;->A:J

    :goto_3
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->B:J

    iget-wide v2, p0, Lcom/bytedance/apm/util/g;->A:J

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/bytedance/apm/util/g;->a(JJ)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/util/g;->C:D

    goto :goto_4

    :cond_3
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/util/g;->A:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_4
    invoke-static {}, Landroid/os/Environment;->isExternalStorageRemovable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/util/g;->E:Z

    return-void
.end method


# virtual methods
.method public addConstantDeviceInfo(Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/apm/util/g;->addConstantDeviceInfo(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method public addConstantDeviceInfo(Lorg/json/JSONObject;Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/util/g;->addCpuInfo(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/util/g;->addConstantMemInfo(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/util/g;->addStorageInfo(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public addConstantMemInfo(Lorg/json/JSONObject;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "apm_physical_mem"

    iget v1, p0, Lcom/bytedance/apm/util/g;->n:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "apm_malloc_impl"

    iget-object v1, p0, Lcom/bytedance/apm/util/g;->s:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    :goto_0
    return-void
.end method

.method public addCpuInfo(Lorg/json/JSONObject;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "apm_is_app_64"

    iget-boolean v1, p0, Lcom/bytedance/apm/util/g;->j:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "apm_is_device_64"

    iget-boolean v1, p0, Lcom/bytedance/apm/util/g;->k:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "apm_cpu_model"

    iget-object v1, p0, Lcom/bytedance/apm/util/g;->l:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget v0, p0, Lcom/bytedance/apm/util/g;->m:I

    if-lez v0, :cond_1

    const-string v1, "apm_cpu_core_num"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_1
    :goto_0
    return-void
.end method

.method public addRealTimeDeviceInfo(Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/apm/util/g;->addRealTimeDeviceInfo(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method public addRealTimeDeviceInfo(Lorg/json/JSONObject;Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/util/g;->addRealTimeMemInfo(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public addRealTimeMemInfo(Lorg/json/JSONObject;)V
    .locals 3

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/util/g;->h()V

    const-string v0, "apm_native_heap_size"

    iget-wide v1, p0, Lcom/bytedance/apm/util/g;->o:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "apm_java_heap_leak"

    iget-boolean v1, p0, Lcom/bytedance/apm/util/g;->p:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "apm_java_heap_used"

    iget-wide v1, p0, Lcom/bytedance/apm/util/g;->r:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "apm_java_heap_max"

    iget-wide v1, p0, Lcom/bytedance/apm/util/g;->q:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    :goto_0
    return-void
.end method

.method public addStorageInfo(Lorg/json/JSONObject;)V
    .locals 6

    if-eqz p1, :cond_4

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->u:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->v:J

    const-wide/32 v4, 0x100000

    div-long/2addr v0, v4

    const-string v4, "apm_sys_avail_size"

    invoke-virtual {p1, v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "apm_sys_avail_ratio"

    iget-wide v4, p0, Lcom/bytedance/apm/util/g;->w:D

    invoke-virtual {p1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->x:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->y:J

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/util/g;->a(J)J

    move-result-wide v0

    const-string v4, "apm_data_avail_size"

    invoke-virtual {p1, v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "apm_data_avail_ratio"

    iget-wide v4, p0, Lcom/bytedance/apm/util/g;->z:D

    invoke-virtual {p1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_2
    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->A:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3

    iget-wide v0, p0, Lcom/bytedance/apm/util/g;->B:J

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/util/g;->a(J)J

    move-result-wide v0

    const-string v2, "apm_sd_avail_size"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "apm_sd_avail_ratio"

    iget-wide v1, p0, Lcom/bytedance/apm/util/g;->C:D

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_3
    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->D:Z

    if-eqz v0, :cond_4

    const-string v0, "apm_external_removable"

    iget-boolean v1, p0, Lcom/bytedance/apm/util/g;->E:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_4
    :goto_0
    return-void
.end method

.method public isEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/util/g;->i:Z

    return v0
.end method
