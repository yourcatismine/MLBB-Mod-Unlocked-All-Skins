.class public Lgsdk/impl/crash/isolate/e;
.super Ljava/lang/Object;
.source "NpthParams.java"

# interfaces
.implements Lcom/bytedance/crash/ICommonParams;


# instance fields
.field private final a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;


# direct methods
.method public constructor <init>(Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    return-void
.end method


# virtual methods
.method public getCommonParams()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getAid()Ljava/lang/String;

    move-result-object v1

    const-string v2, "aid"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getChannel()Ljava/lang/String;

    move-result-object v1

    const-string v2, "channel"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashService;->getParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isUseDefaultDeviceId()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/TeaAgent;->getServerDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPatchInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPluginInfo()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserId()J
    .locals 5

    const-wide/16 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lgsdk/impl/crash/isolate/e;->a:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "npth get uid error: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CrashService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-wide v0
.end method
