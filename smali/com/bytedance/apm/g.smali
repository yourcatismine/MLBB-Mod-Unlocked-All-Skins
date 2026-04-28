.class public Lcom/bytedance/apm/g;
.super Ljava/lang/Object;
.source "CommonParams.java"


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:I

.field private f:Ljava/lang/String;

.field private g:I

.field private h:I

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Lorg/json/JSONObject;

.field private l:Lorg/json/JSONObject;

.field private m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAid()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/g;->a:I

    return v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getDynamicHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->k:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getManifestVersionCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/g;->g:I

    return v0
.end method

.method public getParamExtras()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/g;->m:Ljava/util/Map;

    return-object v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getReleaseBuild()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getSession()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm/core/c;->getSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStaticHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->l:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getUid()J
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getDynamicParams()Lcom/bytedance/apm/core/c;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm/core/c;->getUid()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getUpdateVersionCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/g;->e:I

    return v0
.end method

.method public getVersionCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/g;->h:I

    return v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/g;->f:Ljava/lang/String;

    return-object v0
.end method

.method public setAid(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/g;->a:I

    return-void
.end method

.method public setAppVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->i:Ljava/lang/String;

    return-void
.end method

.method public setChannel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->d:Ljava/lang/String;

    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->b:Ljava/lang/String;

    return-void
.end method

.method public setDynamicHeaderExtras(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->k:Lorg/json/JSONObject;

    return-void
.end method

.method public setManifestVersionCode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/g;->g:I

    return-void
.end method

.method public setParamExtras(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm/g;->m:Ljava/util/Map;

    return-void
.end method

.method public setProcessName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->c:Ljava/lang/String;

    return-void
.end method

.method public setReleaseBuild(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->j:Ljava/lang/String;

    return-void
.end method

.method public setStaticHeaderExtras(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->l:Lorg/json/JSONObject;

    return-void
.end method

.method public setUpdateVersionCode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/g;->e:I

    return-void
.end method

.method public setVersionCode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/g;->h:I

    return-void
.end method

.method public setVersionName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/g;->f:Ljava/lang/String;

    return-void
.end method
