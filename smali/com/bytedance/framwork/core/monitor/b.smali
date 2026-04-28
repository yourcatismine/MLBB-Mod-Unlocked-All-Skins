.class public Lcom/bytedance/framwork/core/monitor/b;
.super Ljava/lang/Object;
.source "MonitorCommon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/monitor/b$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final a:Lcom/bytedance/framwork/core/monitor/b;

.field private static volatile b:Lcom/bytedance/apm/alog/f;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/framwork/core/monitor/b;

    invoke-direct {v0}, Lcom/bytedance/framwork/core/monitor/b;-><init>()V

    sput-object v0, Lcom/bytedance/framwork/core/monitor/b;->a:Lcom/bytedance/framwork/core/monitor/b;

    new-instance v0, Lcom/bytedance/apm/alog/c;

    invoke-direct {v0}, Lcom/bytedance/apm/alog/c;-><init>()V

    sput-object v0, Lcom/bytedance/framwork/core/monitor/b;->b:Lcom/bytedance/apm/alog/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/monitor/b$a;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/bytedance/framwork/core/monitor/b;->init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/monitor/b$a;)Z

    move-result p0

    return p0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, ".zip"

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/framwork/core/monitor/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/apm/util/i;->zip(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/d;)V
    .locals 9

    sget-object v0, Lcom/bytedance/framwork/core/monitor/b;->b:Lcom/bytedance/apm/alog/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v2, Lcom/bytedance/framwork/core/monitor/b;->b:Lcom/bytedance/apm/alog/f;

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v4, p0

    move-wide v5, p1

    move-wide v7, p3

    invoke-interface/range {v2 .. v8}, Lcom/bytedance/apm/alog/f;->getUploadAlogFiles(Landroid/content/Context;Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    const-string v3, "apm_event_stats_alog_fail"

    const/4 v4, 0x0

    if-nez v2, :cond_4

    invoke-static {v0}, Lcom/bytedance/framwork/core/monitor/b;->b(Ljava/util/List;)Lcom/bytedance/apm/entity/n;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/framwork/core/monitor/b;->a(Lcom/bytedance/apm/entity/n;)Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x5

    invoke-static {v3, p0, v1}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    if-eqz p6, :cond_1

    invoke-interface {p6, v4, v1}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/framwork/core/monitor/b;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v5

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v7

    move-object v6, p5

    invoke-static/range {v2 .. v7}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p0

    goto :goto_1

    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v7

    move-object v6, p5

    invoke-static/range {v2 .. v7}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p0

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :goto_1
    if-eqz p6, :cond_7

    invoke-interface {p6, p0, v1}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    goto :goto_4

    :cond_4
    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "e_dir"

    invoke-virtual {p5, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "e_start_time"

    invoke-virtual {p5, v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "e_end_time"

    invoke-virtual {p5, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p2, "e_file"

    if-eqz p0, :cond_6

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "["

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length p3, p1

    const/4 p4, 0x0

    :goto_2
    if-ge p4, p3, :cond_5

    aget-object v0, p1, p4

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    :cond_5
    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_6
    const-string p0, "null"

    invoke-virtual {p5, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_3
    const/4 p0, 0x4

    invoke-static {v3, p0, p5}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    if-eqz p6, :cond_7

    :try_start_2
    invoke-interface {p6, v4, v1}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_7
    :goto_4
    return-void
.end method

.method private static a(Lcom/bytedance/apm/entity/n;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V
    .locals 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/b;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V

    return-void
.end method

.method public static activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V
    .locals 10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v9, Lcom/bytedance/framwork/core/monitor/b$2;

    move-object v1, v9

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/framwork/core/monitor/b$2;-><init>(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V

    invoke-virtual {v0, v9}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Ljava/util/List;)Lcom/bytedance/apm/entity/n;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/entity/n;"
        }
    .end annotation

    new-instance v0, Lcom/bytedance/apm/entity/n;

    invoke-direct {v0}, Lcom/bytedance/apm/entity/n;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "aid"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setAid(Ljava/lang/String;)V

    const-string v2, "device_id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setDid(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/util/z;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/util/z;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, "main"

    :goto_0
    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setProcessName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/entity/n;->setAlogFiles(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/entity/n;->setCommonParams(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/framwork/core/monitor/b;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/monitor/b;->a:Lcom/bytedance/framwork/core/monitor/b;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/monitor/b$a;)Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object p0

    invoke-static {}, Lcom/bytedance/apm/config/e;->builder()Lcom/bytedance/apm/config/e$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/e$a;->params(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    new-instance v0, Lcom/bytedance/framwork/core/monitor/b$1;

    invoke-direct {v0, p2}, Lcom/bytedance/framwork/core/monitor/b$1;-><init>(Lcom/bytedance/framwork/core/monitor/b$a;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/config/e$a;->dynamicParams(Lcom/bytedance/apm/core/c;)Lcom/bytedance/apm/config/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/config/e$a;->build()Lcom/bytedance/apm/config/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->start(Lcom/bytedance/apm/config/e;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static setConfigUrl(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->setConfigUrlCompat(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static setDefaultReportUrlList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->setDefaultLogReportUrlsCompat(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static setExceptionUploadUrl(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/article/common/monitor/stack/b;->setUploadUrl(Ljava/lang/String;)V

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->setExceptionLogReportUrlsCompat(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public static setStopWhenInBackground(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/apm/c;->setStopWhenBackground(Z)V

    return-void
.end method

.method public static tryUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V
    .locals 8

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    if-eqz p6, :cond_3

    invoke-interface {p6}, Lcom/bytedance/article/common/monitor/alog/a;->flushAlogDataToFile()V

    :cond_3
    const/4 v7, 0x0

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-static/range {v1 .. v7}, Lcom/bytedance/framwork/core/monitor/b;->a(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/d;)V

    return-void
.end method


# virtual methods
.method public addHeaderInfo(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p1, p2}, Lcom/bytedance/apm/c;->extendHeader(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
