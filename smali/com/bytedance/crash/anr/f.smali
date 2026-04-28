.class public Lcom/bytedance/crash/anr/f;
.super Ljava/lang/Object;
.source "ANRUtils.java"


# static fields
.field private static a:Ljava/lang/String; = null

.field private static b:J = -0x1L

.field private static c:Z

.field private static d:Landroid/os/FileObserver;

.field private static e:Landroid/app/ActivityManager$ProcessErrorStateInfo;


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

.method static a(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/anr/f;->a(Landroid/content/Context;I[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static a(Landroid/content/Context;I[I)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x100

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-boolean v1, Lcom/bytedance/crash/anr/f;->c:Z

    const-string p0, "TEST_ANR_INFO"

    return-object p0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/bytedance/crash/anr/f;->b:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    const/4 v0, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    return-object v0

    :cond_1
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/util/b;->getProcessErrorStateInfo(Landroid/content/Context;I)Landroid/app/ActivityManager$ProcessErrorStateInfo;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    iget v3, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    if-eq v2, v3, :cond_2

    if-eqz p2, :cond_5

    iget-object v2, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_2
    sget-object p0, Lcom/bytedance/crash/anr/f;->e:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    if-eqz p0, :cond_3

    invoke-static {p0, p1}, Lcom/bytedance/crash/anr/b;->a(Landroid/app/ActivityManager$ProcessErrorStateInfo;Landroid/app/ActivityManager$ProcessErrorStateInfo;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/crash/anr/f;->b:J

    return-object v0

    :cond_3
    sput-object p1, Lcom/bytedance/crash/anr/f;->e:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    sput-object v0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/bytedance/crash/anr/f;->b:J

    sput-boolean v1, Lcom/bytedance/crash/anr/f;->c:Z

    if-eqz p2, :cond_4

    iget p0, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    aput p0, p2, v1

    :cond_4
    invoke-static {p1}, Lcom/bytedance/crash/anr/b;->a(Landroid/app/ActivityManager$ProcessErrorStateInfo;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    nop

    :cond_5
    sget-object p0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    if-eqz p0, :cond_7

    if-eqz p2, :cond_6

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    aput p1, p2, v1

    :cond_6
    const/4 p1, 0x1

    sput-boolean p1, Lcom/bytedance/crash/anr/f;->c:Z

    sput-object v0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sput-wide p1, Lcom/bytedance/crash/anr/f;->b:J

    return-object p0

    :cond_7
    return-object v0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static a()Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v5, :cond_1

    iget v5, v5, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v5, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_3

    return v1

    :cond_3
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getProcessesInErrorState()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    if-eqz v3, :cond_4

    iget v5, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    if-ne v5, v2, :cond_4

    iget v0, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->condition:I

    if-ne v0, v4, :cond_5

    const/4 v0, 0x1

    goto :goto_1

    :cond_5
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_6

    return v1

    :cond_6
    return v4
.end method

.method public static b(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/anr/f;->b(Landroid/content/Context;I[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;I[I)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x100

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-boolean v1, Lcom/bytedance/crash/anr/f;->c:Z

    const-string p0, "TEST_ANR_INFO"

    return-object p0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/bytedance/crash/anr/f;->b:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    const/4 v0, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    return-object v0

    :cond_1
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/anr/f;->c(Landroid/content/Context;I)Landroid/app/ActivityManager$ProcessErrorStateInfo;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    iget v3, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    if-eq v2, v3, :cond_2

    if-eqz p2, :cond_5

    iget-object v2, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_2
    sget-object p0, Lcom/bytedance/crash/anr/f;->e:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    if-eqz p0, :cond_3

    invoke-static {p0, p1}, Lcom/bytedance/crash/anr/b;->a(Landroid/app/ActivityManager$ProcessErrorStateInfo;Landroid/app/ActivityManager$ProcessErrorStateInfo;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/crash/anr/f;->b:J

    return-object v0

    :cond_3
    sput-object p1, Lcom/bytedance/crash/anr/f;->e:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    sput-object v0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/bytedance/crash/anr/f;->b:J

    sput-boolean v1, Lcom/bytedance/crash/anr/f;->c:Z

    if-eqz p2, :cond_4

    iget p0, p1, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    aput p0, p2, v1

    :cond_4
    invoke-static {p1}, Lcom/bytedance/crash/anr/b;->a(Landroid/app/ActivityManager$ProcessErrorStateInfo;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    nop

    :cond_5
    sget-object p0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    if-eqz p0, :cond_7

    if-eqz p2, :cond_6

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    aput p1, p2, v1

    :cond_6
    const/4 p1, 0x1

    sput-boolean p1, Lcom/bytedance/crash/anr/f;->c:Z

    sput-object v0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sput-wide p1, Lcom/bytedance/crash/anr/f;->b:J

    return-object p0

    :cond_7
    return-object v0
.end method

.method public static b()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isApplicationBackground(Landroid/content/Context;)Z

    move-result v0

    invoke-static {}, Lcom/bytedance/crash/anr/f;->c()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static c(Landroid/content/Context;I)Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .locals 6

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_4

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getProcessesInErrorState()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    iget v4, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->condition:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    goto :goto_1

    :cond_1
    return-object v3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    if-eq p1, v1, :cond_4

    invoke-static {}, Lcom/bytedance/crash/anr/d;->noRun()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const-wide/16 v2, 0x258

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0
.end method

.method public static c()Z
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "anr_show_background"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public static getMainThreadAnrTrace()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/ae;->getStackInfo([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/anr/f;->getMainThreadAnrTrace(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getMainThreadAnrTrace(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "thread_number"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "mainStackFromTrace"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isLastAnrFromFile()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/f;->c:Z

    return v0
.end method

.method public static onSignal()V
    .locals 0

    return-void
.end method

.method public static registerObserverAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/anr/f;->d:Landroid/os/FileObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/FileObserver;->stopWatching()V

    :cond_0
    new-instance v0, Lcom/bytedance/crash/anr/f$1;

    const/16 v1, 0x88

    invoke-direct {v0, p0, v1, p1, p0}, Lcom/bytedance/crash/anr/f$1;-><init>(Ljava/lang/String;ILcom/bytedance/crash/IFileContentGetter;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/anr/f;->d:Landroid/os/FileObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V

    return-void
.end method

.method public static testAnrInfo(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/anr/f;->a:Ljava/lang/String;

    return-void
.end method
