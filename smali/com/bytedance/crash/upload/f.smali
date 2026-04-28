.class public Lcom/bytedance/crash/upload/f;
.super Ljava/lang/Object;
.source "CrashUploadManager.java"


# static fields
.field private static volatile a:Lcom/bytedance/crash/upload/f;


# instance fields
.field private final b:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/upload/f;->b:Landroid/content/Context;

    return-void
.end method

.method public static getInstance()Lcom/bytedance/crash/upload/f;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/f;->a:Lcom/bytedance/crash/upload/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/upload/f;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/f;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/bytedance/crash/upload/f;->a:Lcom/bytedance/crash/upload/f;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/upload/f;->a:Lcom/bytedance/crash/upload/f;

    return-object v0
.end method


# virtual methods
.method public a(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;J)Z
    .locals 8

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/bytedance/crash/upload/f;->a(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;J)Z

    move-result p1

    return p1
.end method

.method public a(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;J)Z
    .locals 0

    invoke-virtual/range {p0 .. p7}, Lcom/bytedance/crash/upload/f;->b(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;J)Lcom/bytedance/crash/upload/p;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p1

    return p1
.end method

.method public b(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;J)Lcom/bytedance/crash/upload/p;
    .locals 6

    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getNativeUploadUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "header"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p1, p4}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    new-array v3, v3, [Lcom/bytedance/crash/util/m$b;

    new-instance v4, Lcom/bytedance/crash/util/m$b;

    const/4 v5, 0x1

    invoke-direct {v4, p3, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v4, v3, v1

    new-instance p3, Lcom/bytedance/crash/util/m$b;

    invoke-direct {p3, p4, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object p3, v3, v5

    new-instance p3, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object p4

    invoke-direct {p3, p4, v1}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 p4, 0x2

    aput-object p3, v3, p4

    if-nez p5, :cond_0

    const/4 p3, 0x0

    goto :goto_1

    :cond_0
    new-instance p3, Lcom/bytedance/crash/util/m$b;

    invoke-direct {p3, p5, v1}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    :goto_1
    const/4 p4, 0x3

    aput-object p3, v3, p4

    invoke-static {p6, p7}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object p3

    const/4 p4, 0x4

    aput-object p3, v3, p4

    const-string p3, "alive_pids"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/nativecrash/i;->getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;

    move-result-object p1

    const/4 p3, 0x5

    aput-object p1, v3, p3

    invoke-static {v0, v2, p2, v3}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    new-instance p2, Lcom/bytedance/crash/upload/p;

    const/16 p3, 0xcf

    invoke-direct {p2, p3}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    move-object p1, p2

    :goto_2
    return-object p1
.end method

.method public uploadANR(Lorg/json/JSONObject;JZLjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "JZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "header"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/crash/upload/f;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v4, 0x0

    invoke-static {p2, p3, v3, v4, v4}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/crash/upload/g;->isCrashEncrypt()Z

    move-result v3

    invoke-static {v1, v2, v0, p1, v3}, Lcom/bytedance/crash/util/m;->writeCrashFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Ljava/lang/String;

    if-eqz p4, :cond_3

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result p4

    if-eqz p4, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string p4, "upload_scene"

    const-string v2, "direct"

    invoke-virtual {p1, p4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "crash_uuid"

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableAnrAllProcessTrace()Z

    move-result p4

    iget-object v2, p0, Lcom/bytedance/crash/upload/f;->b:Landroid/content/Context;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/f;->onCrash(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V

    invoke-static {p1, v2}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V

    sget-object v3, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v3}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/bytedance/crash/util/m$b;

    new-instance v7, Lcom/bytedance/crash/util/m$b;

    const/4 v8, 0x1

    invoke-direct {v7, v2, v8}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v7, v6, v4

    invoke-static {p2, p3}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object p2

    aput-object p2, v6, v8

    new-instance p2, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object p3

    invoke-direct {p2, p3, v4}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 p3, 0x2

    aput-object p2, v6, p3

    if-eqz p4, :cond_2

    const-string p2, "alive_pids"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/nativecrash/i;->getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    const/4 p2, 0x3

    aput-object p1, v6, p2

    invoke-static {v3, v0, v5, v6}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/crash/upload/f;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p5, p1}, Lcom/bytedance/crash/alog/a;->uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    :goto_1
    return-void
.end method

.method public uploadAlogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "real upload alog "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "npth"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getAlogUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lcom/bytedance/crash/upload/g;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public uploadAsanReportFile(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getAsanUploadUrl()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/CrashType;->ASAN:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "header"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    new-array v3, v3, [Lcom/bytedance/crash/util/m$b;

    new-instance v4, Lcom/bytedance/crash/util/m$b;

    const/4 v5, 0x1

    invoke-direct {v4, p2, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v4, v3, v0

    new-instance p2, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {p2, v4, v0}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object p2, v3, v5

    new-instance p2, Lcom/bytedance/crash/util/m$b;

    invoke-direct {p2, p3, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 p3, 0x2

    aput-object p2, v3, p3

    invoke-static {v2, v1, p1, v3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :goto_0
    return v0
.end method

.method public uploadCustomCrash(Lorg/json/JSONObject;)V
    .locals 2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/f$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/crash/upload/f$1;-><init>(Lcom/bytedance/crash/upload/f;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public uploadDart(JLorg/json/JSONObject;)Z
    .locals 2

    const/4 p1, 0x0

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Lorg/json/JSONObject;->length()I

    move-result p2

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object p2

    const-string v0, "header"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "upload_scene"

    const-string v1, "direct"

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/bytedance/crash/upload/g;->uploadJavaCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "upload dart success"

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    :cond_1
    return p1

    :catchall_0
    move-exception p2

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return p1
.end method

.method public uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    invoke-static {p2}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/g;->uploadLaunchCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "upload event success"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public uploadGame(Lorg/json/JSONObject;)V
    .locals 3

    invoke-static {p1}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "header"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "upload_scene"

    const-string v2, "direct"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/crash/upload/g;->uploadJavaCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "upload game success"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method
