.class public Lcom/bytedance/crash/alog/a;
.super Ljava/lang/Object;
.source "AlogUploadManager.java"


# static fields
.field public static final ERR_NORMAL:Ljava/lang/String; = "normal"

.field public static final ERR_NO_AID:Ljava/lang/String; = "no_aid"

.field public static final ERR_NO_ALOG_FILES:Ljava/lang/String; = "no_files"

.field public static final ERR_NO_DID:Ljava/lang/String; = "no_did"

.field public static final ERR_NO_PROCESS:Ljava/lang/String; = "no_process"

.field public static final ERR_UNKNOWN:Ljava/lang/String; = "unknown"

.field private static volatile d:Lcom/bytedance/crash/alog/a;


# instance fields
.field private volatile a:Ljava/lang/String;

.field private volatile b:Lcom/bytedance/crash/alog/d;

.field private volatile c:Lcom/bytedance/crash/alog/e;

.field private volatile e:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/bytedance/crash/entity/g;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "no_aid"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getDid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "no_did"

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "no_process"

    return-object p0

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getAlogFiles()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getAlogFiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const-string p0, "normal"

    return-object p0

    :cond_4
    :goto_0
    const-string p0, "no_files"

    return-object p0
.end method

.method public static buildUploadRequest(Ljava/util/List;Ljava/lang/String;)Lcom/bytedance/crash/entity/g;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bytedance/crash/entity/g;"
        }
    .end annotation

    new-instance v0, Lcom/bytedance/crash/entity/g;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/g;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getParamsMap()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "aid"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/entity/g;->setAid(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/entity/g;->setDid(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/entity/g;->setProcessName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/entity/g;->setAlogFiles(Ljava/util/List;)V

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/crash/alog/a;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/alog/a;->d:Lcom/bytedance/crash/alog/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/alog/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/alog/a;->d:Lcom/bytedance/crash/alog/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/alog/a;

    invoke-direct {v1}, Lcom/bytedance/crash/alog/a;-><init>()V

    sput-object v1, Lcom/bytedance/crash/alog/a;->d:Lcom/bytedance/crash/alog/a;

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
    sget-object v0, Lcom/bytedance/crash/alog/a;->d:Lcom/bytedance/crash/alog/a;

    return-object v0
.end method

.method public static uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "normal"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "upload alog "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "npth"

    invoke-static {v2, v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/alog/a;->buildUploadRequest(Ljava/util/List;Ljava/lang/String;)Lcom/bytedance/crash/entity/g;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/alog/a;->a(Lcom/bytedance/crash/entity/g;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getAid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getDid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/g;->getAlogFiles()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, v1, v2, v3, p0}, Lcom/bytedance/crash/upload/f;->uploadAlogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    return-object v0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p1

    const-string v0, "NPTH_CATCH"

    invoke-virtual {p1, v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    const-string p0, "unknown"

    return-object p0
.end method


# virtual methods
.method public collectAlog(JLjava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/NpthAlogApi;->getAlogFilesInit()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "npth"

    const-string v1, "use AlogApi: getAlogFiles"

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/bytedance/crash/NpthAlogApi;->getAlogFiles(JLjava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    nop

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/crash/alog/a;->a:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    iget-object v3, p0, Lcom/bytedance/crash/alog/a;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->c:Lcom/bytedance/crash/alog/e;

    instance-of v0, v0, Lcom/bytedance/crash/alog/c;

    if-eqz v0, :cond_3

    new-instance v0, Lcom/bytedance/crash/alog/c;

    invoke-direct {v0, p3}, Lcom/bytedance/crash/alog/c;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->c:Lcom/bytedance/crash/alog/e;

    :goto_0
    move-object v7, v0

    move-object v2, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/crash/alog/a;->collectAlog(Ljava/lang/String;JLjava/lang/String;Lcom/bytedance/crash/alog/e;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public collectAlog(JLjava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public collectAlog(Ljava/lang/String;JLjava/lang/String;Lcom/bytedance/crash/alog/e;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/alog/e;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    if-eqz p5, :cond_3

    invoke-interface {p5, p1, p2, p3}, Lcom/bytedance/crash/alog/e;->getUploadAlogFiles(Ljava/lang/String;J)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    if-eqz p4, :cond_2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const-string p4, "collect alog: "

    invoke-static {p4, p3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p4, "collectAlog"

    invoke-static {p4, p3}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-object p1

    :cond_3
    return-object v1
.end method

.method public flushData()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthAlogApi;->sAlogFlushInit()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "npth"

    const-string v1, "use AlogApi: flushAlogSync"

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthAlogApi;->flushAlogSync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->b:Lcom/bytedance/crash/alog/d;

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->b:Lcom/bytedance/crash/alog/d;

    invoke-interface {v0}, Lcom/bytedance/crash/alog/d;->flushAlogDataToFile()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public isInit()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/alog/a;->a:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthAlogApi;->isAlogInit()Z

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

.method public setUploadContextInfo(Ljava/lang/String;Lcom/bytedance/crash/alog/d;Lcom/bytedance/crash/alog/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/alog/a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/alog/a;->b:Lcom/bytedance/crash/alog/d;

    iput-object p3, p0, Lcom/bytedance/crash/alog/a;->c:Lcom/bytedance/crash/alog/e;

    iget-boolean p1, p0, Lcom/bytedance/crash/alog/a;->e:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/crash/alog/a;->e:Z

    :cond_0
    return-void
.end method
