.class public Lcom/bytedance/apm/data/pipeline/a;
.super Lcom/bytedance/apm/data/a;
.source "CommonDataPipeline.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/apm/data/a<",
        "Lcom/bytedance/apm/data/b;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile b:Lcom/bytedance/apm/data/pipeline/a;


# instance fields
.field private a:Lcom/bytedance/apm/data/pipeline/b;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/data/a;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/data/pipeline/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/data/pipeline/a;->b:Lcom/bytedance/apm/data/pipeline/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/data/pipeline/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/data/pipeline/a;->b:Lcom/bytedance/apm/data/pipeline/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/data/pipeline/a;

    invoke-direct {v1}, Lcom/bytedance/apm/data/pipeline/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm/data/pipeline/a;->b:Lcom/bytedance/apm/data/pipeline/a;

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
    sget-object v0, Lcom/bytedance/apm/data/pipeline/a;->b:Lcom/bytedance/apm/data/pipeline/a;

    return-object v0
.end method


# virtual methods
.method protected c(Lcom/bytedance/apm/data/b;)V
    .locals 9

    const-string v0, " ,sample: "

    const-string v1, "logType: "

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->packLog()Lorg/json/JSONObject;

    move-result-object v8

    invoke-interface {p1, v8}, Lcom/bytedance/apm/data/b;->isSampled(Lorg/json/JSONObject;)Z

    move-result v6

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    :try_start_0
    sget-object v2, Lcom/bytedance/apm/logging/b;->TAG_FLOW:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getTypeLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subType: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getSubTypeLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "data: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    aput-object v1, v3, v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v3, v1

    invoke-static {v2, v3}, Lcom/bytedance/apm/logging/e;->iJson(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    if-nez v6, :cond_1

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->supportFetch()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getTypeLabel()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getSubTypeLabel()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    move-object v2, p0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/apm/data/pipeline/a;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ZZ)V

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/a;->a:Lcom/bytedance/apm/data/pipeline/b;

    if-eqz v0, :cond_2

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getTypeLabel()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/bytedance/apm/data/b;->getSubTypeLabel()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1, v8}, Lcom/bytedance/apm/data/pipeline/b;->deliver(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_2
    return-void
.end method

.method public setCommonDataListener(Lcom/bytedance/apm/data/pipeline/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/pipeline/a;->a:Lcom/bytedance/apm/data/pipeline/b;

    return-void
.end method
