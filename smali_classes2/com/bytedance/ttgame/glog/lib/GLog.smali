.class public Lcom/bytedance/ttgame/glog/lib/GLog;
.super Lcom/bytedance/ttgame/glog/lib/GLogImpl;
.source "GLog.java"


# static fields
.field private static volatile gLog:Lcom/bytedance/ttgame/glog/lib/GLog;


# instance fields
.field private enableI18n:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;-><init>()V

    return-void
.end method

.method public static newInstance()Lcom/bytedance/ttgame/glog/lib/GLog;
    .locals 2

    sget-object v0, Lcom/bytedance/ttgame/glog/lib/GLog;->gLog:Lcom/bytedance/ttgame/glog/lib/GLog;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/ttgame/glog/lib/GLog;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/ttgame/glog/lib/GLog;->gLog:Lcom/bytedance/ttgame/glog/lib/GLog;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/ttgame/glog/lib/GLog;

    invoke-direct {v1}, Lcom/bytedance/ttgame/glog/lib/GLog;-><init>()V

    sput-object v1, Lcom/bytedance/ttgame/glog/lib/GLog;->gLog:Lcom/bytedance/ttgame/glog/lib/GLog;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/ttgame/glog/lib/GLog;->gLog:Lcom/bytedance/ttgame/glog/lib/GLog;

    return-object v0
.end method


# virtual methods
.method public changeLevel(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->changeLevel(I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic cloudCollect(Ljava/lang/String;JJ)V
    .locals 0

    invoke-super/range {p0 .. p5}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->cloudCollect(Ljava/lang/String;JJ)V

    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    const-string v0, ""

    invoke-static {p1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public getLogDirPath()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public header(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->header(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public init(Lcom/bytedance/ttgame/glog/api/GLogConfig;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->isEnableI18n()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    const-string v0, "---------init GLog I18N."

    const-string v1, "GLog"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->init(Lcom/bytedance/ttgame/glog/api/GLogConfig;)V

    goto :goto_0

    :cond_0
    const-string p1, "---------close i18n GLog feature, use Android Log instead."

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLog;->enableI18n:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
