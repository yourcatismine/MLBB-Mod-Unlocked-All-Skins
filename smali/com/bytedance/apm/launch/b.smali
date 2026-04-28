.class public Lcom/bytedance/apm/launch/b;
.super Ljava/lang/Object;
.source "LaunchAnalysisContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/launch/b$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "LaunchAnalysis"


# instance fields
.field private b:Lcom/bytedance/apm/launch/f;

.field private c:Lcom/bytedance/apm/trace/b$a;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/launch/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/launch/b;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/launch/b;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/launch/b$a;->a()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public declared-synchronized getConfig()Lcom/bytedance/apm/launch/f;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/launch/b;->b:Lcom/bytedance/apm/launch/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/launch/f$a;

    invoke-direct {v0}, Lcom/bytedance/apm/launch/f$a;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/f$a;->build()Lcom/bytedance/apm/launch/f;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/launch/b;->b:Lcom/bytedance/apm/launch/f;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/launch/b;->b:Lcom/bytedance/apm/launch/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMonitorConfig()Lcom/bytedance/apm/trace/b$a;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/launch/b;->c:Lcom/bytedance/apm/trace/b$a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/trace/b$a$a;

    invoke-direct {v0}, Lcom/bytedance/apm/trace/b$a$a;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/b$a$a;->build()Lcom/bytedance/apm/trace/b$a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/launch/b;->c:Lcom/bytedance/apm/trace/b$a;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/launch/b;->c:Lcom/bytedance/apm/trace/b$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public logD(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LaunchAnalysis"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public logE(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notice!!!+ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LaunchAnalysis"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public logI(Ljava/lang/String;)V
    .locals 1

    const-string v0, "LaunchAnalysis"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public declared-synchronized setConfig(Lcom/bytedance/apm/launch/f;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm/launch/b;->b:Lcom/bytedance/apm/launch/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMonitorConfig(Lcom/bytedance/apm/trace/b$a;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm/launch/b;->c:Lcom/bytedance/apm/trace/b$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
