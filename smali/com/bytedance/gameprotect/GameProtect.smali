.class public final Lcom/bytedance/gameprotect/GameProtect;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static GP_DISABLED:Z = false

.field private static GP_STARTED:Z = false

.field private static final NOT_INITIALIZED_EXCEPTION:Ljava/lang/String; = "GameProtect Not Initialized!"

.field private static final OPTION_SET_PRIORITY:I = 0x1

.field public static final PRIORITY_ABOVE_NORMAL:I = 0x4

.field public static final PRIORITY_BELOW_NORMAL:I = 0x2

.field public static final PRIORITY_HIGHEST:I = 0x5

.field public static final PRIORITY_LOWEST:I = 0x1

.field public static final PRIORITY_NORMAL:I = 0x3

.field private static mDriverThread:Lcom/bytedance/gameprotect/g; = null

.field private static sIsUnInitialized:Z = true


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

.method public static declared-synchronized init(Lcom/bytedance/gameprotect/UserConfig;)V
    .locals 3

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/bytedance/gameprotect/UserConfig;->gpLoadType:Ljava/lang/String;

    const-string v2, "AAR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "gp"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :cond_2
    new-instance v1, Lcom/bytedance/gameprotect/g;

    iget-object v2, p0, Lcom/bytedance/gameprotect/UserConfig;->appContext:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/bytedance/gameprotect/g;-><init>(Landroid/content/Context;Lcom/bytedance/gameprotect/UserConfig;)V

    sput-object v1, Lcom/bytedance/gameprotect/GameProtect;->mDriverThread:Lcom/bytedance/gameprotect/g;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const/4 p0, 0x0

    sput-boolean p0, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isEmulator(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v0, :cond_1

    invoke-static {p0, p1, p2}, Lcom/bytedance/gameprotect/h;->a(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "GameProtect Not Initialized!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized reportRiskInfo(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "GameProtect Not Initialized!"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v1, :cond_1

    invoke-static {p0, p1}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ltt/g/p/f/n/n;->a()Ltt/g/p/f/n/n;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Ltt/g/p/f/n/n;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "GameProtect Not Initialized!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setEnabled(Z)V
    .locals 1

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    xor-int/lit8 p0, p0, 0x1

    :try_start_0
    sput-boolean p0, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setPriority(I)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Lcom/bytedance/gameprotect/o;->a(ILjava/lang/String;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "GameProtect Not Initialized!"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized setUserInfo(ILjava/lang/String;)V
    .locals 4

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v1, :cond_1

    const-string v1, ""

    const-wide/16 v2, -0x1

    invoke-static {p0, p1, v2, v3, v1}, Lcom/bytedance/gameprotect/GameProtect;->setUserInfo(ILjava/lang/String;JLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "GameProtect Not Initialized!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setUserInfo(ILjava/lang/String;JLjava/lang/String;)V
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v1, :cond_1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(ILjava/lang/String;JLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "GameProtect Not Initialized!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static signHttpGetRequest(Ljava/lang/String;Ljava/util/Map;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/bytedance/gameprotect/n;->a(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public static signHttpPostRequest(Ljava/lang/String;Ljava/util/Map;[B)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)Z"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/bytedance/gameprotect/n;->a(Ljava/lang/String;Ljava/util/Map;[B)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized startGPInterface()V
    .locals 3

    const-class v0, Lcom/bytedance/gameprotect/GameProtect;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_DISABLED:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->sIsUnInitialized:Z

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_STARTED:Z

    if-nez v1, :cond_1

    const-wide/16 v1, 0x2710

    invoke-static {v1, v2}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(J)V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/gameprotect/GameProtect;->GP_STARTED:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit v0

    return-void

    :cond_2
    :try_start_2
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "GameProtect Not Initialized!"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
