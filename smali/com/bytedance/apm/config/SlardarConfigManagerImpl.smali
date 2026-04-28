.class public Lcom/bytedance/apm/config/SlardarConfigManagerImpl;
.super Ljava/lang/Object;
.source "SlardarConfigManagerImpl.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/IConfigManager;


# instance fields
.field private mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/config/i;

    invoke-direct {v0}, Lcom/bytedance/apm/config/i;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    return-void
.end method


# virtual methods
.method public fetchConfig()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/i;->a()V

    return-void
.end method

.method public forceUpdateFromRemote(Lcom/bytedance/apm/core/d;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/core/d;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/config/i;->forceUpdateFromRemote(Lcom/bytedance/apm/core/d;Ljava/util/List;)V

    return-void
.end method

.method public getConfig()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/i;->getConfigData()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getConfigInt(Ljava/lang/String;I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/config/i;->a(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getConfigJSON(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->d(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getMetricTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getServiceSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getSwitch(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->c(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public initParams(ZLcom/bytedance/apm/core/d;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/bytedance/apm/core/d;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/apm/config/i;->initParams(ZLcom/bytedance/apm/core/d;Ljava/util/List;)V

    return-void
.end method

.method public isConfigReady()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/i;->b()Z

    move-result v0

    return v0
.end method

.method public queryConfig()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/i;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->a(Lcom/bytedance/services/slardar/config/a;)V

    return-void
.end method

.method public registerResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/apm6/a;->registerResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V

    return-void
.end method

.method public unregisterConfigListener(Lcom/bytedance/services/slardar/config/a;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->mSlardarConfigFetcher:Lcom/bytedance/apm/config/i;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/i;->b(Lcom/bytedance/services/slardar/config/a;)V

    return-void
.end method

.method public unregisterResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/apm6/a;->unregisterResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V

    return-void
.end method
