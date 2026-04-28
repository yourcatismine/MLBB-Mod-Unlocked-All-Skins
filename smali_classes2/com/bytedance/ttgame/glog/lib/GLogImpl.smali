.class abstract Lcom/bytedance/ttgame/glog/lib/GLogImpl;
.super Ljava/lang/Object;
.source "GLogImpl.java"

# interfaces
.implements Lcom/bytedance/ttgame/glog/api/GLogApi;


# static fields
.field protected static final TAG:Ljava/lang/String; = "GLog"


# instance fields
.field private final initTips:Ljava/lang/String;

.field private isInit:Z

.field protected logDirPath:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "----- Please initialize GLog first. -----"

    iput-object v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->initTips:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->isInit:Z

    return-void
.end method


# virtual methods
.method public changeLevel(I)V
    .locals 0

    invoke-static {p1}, Lcom/ss/android/agilelogger/a;->changeLevel(I)V

    return-void
.end method

.method public cloudCollect(Ljava/lang/String;JJ)V
    .locals 0

    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public getLogDirPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->logDirPath:Ljava/lang/String;

    return-object v0
.end method

.method public header(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->isInit:Z

    if-nez v0, :cond_0

    const-string p1, "GLog"

    const-string p2, "----- Please initialize GLog first. -----"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {p1, p2, p3}, Lcom/ss/android/agilelogger/a;->header(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public init(Lcom/bytedance/ttgame/glog/api/GLogConfig;)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->isInit:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->getLogDirPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/agilelogger/utils/a;->getDefaultLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->logDirPath:Ljava/lang/String;

    new-instance v0, Lcom/ss/android/agilelogger/b$a;

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ss/android/agilelogger/b$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->isEncrypt()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b$a;->setEncrypt(Z)Lcom/ss/android/agilelogger/b$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->getPubKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b$a;->setPubKey(Ljava/lang/String;)Lcom/ss/android/agilelogger/b$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b$a;->setLevel(I)Lcom/ss/android/agilelogger/b$a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->logDirPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b$a;->setLogDirPath(Ljava/lang/String;)Lcom/ss/android/agilelogger/b$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/agilelogger/b$a;->build()Lcom/ss/android/agilelogger/b;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/agilelogger/a;->init(Lcom/ss/android/agilelogger/b;)Z

    invoke-virtual {p1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->isDebug()Z

    move-result p1

    invoke-static {p1}, Lcom/ss/android/agilelogger/a;->setDebug(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->isInit:Z

    return-void
.end method

.method public log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->isInit:Z

    if-nez v0, :cond_0

    const-string p1, "GLog"

    const-string p2, "----- Please initialize GLog first. -----"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-static {p2, p3}, Lcom/ss/android/agilelogger/a;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    invoke-static {p2, p3}, Lcom/ss/android/agilelogger/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    invoke-static {p2, p3}, Lcom/ss/android/agilelogger/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_6

    instance-of p1, p4, Ljava/lang/Throwable;

    if-eqz p1, :cond_5

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    check-cast p4, Ljava/lang/Throwable;

    invoke-static {p2, p4}, Lcom/ss/android/agilelogger/a;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_4
    check-cast p4, Ljava/lang/Throwable;

    invoke-static {p2, p3, p4}, Lcom/ss/android/agilelogger/a;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_5
    invoke-static {p2, p3}, Lcom/ss/android/agilelogger/a;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const/4 v0, 0x6

    if-ne p1, v0, :cond_9

    instance-of p1, p4, Ljava/lang/Throwable;

    if-eqz p1, :cond_8

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    check-cast p4, Ljava/lang/Throwable;

    invoke-static {p2, p4}, Lcom/ss/android/agilelogger/a;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_7
    check-cast p4, Ljava/lang/Throwable;

    invoke-static {p2, p3, p4}, Lcom/ss/android/agilelogger/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_8
    invoke-static {p2, p3}, Lcom/ss/android/agilelogger/a;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_0
    return-void
.end method

.method public v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/bytedance/ttgame/glog/lib/GLogImpl;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
