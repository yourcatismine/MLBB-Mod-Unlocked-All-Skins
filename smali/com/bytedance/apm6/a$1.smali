.class final Lcom/bytedance/apm6/a$1;
.super Lcom/bytedance/apm6/hub/b;
.source "Apm6.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/a;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/a$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/bytedance/apm6/hub/b;-><init>()V

    return-void
.end method


# virtual methods
.method protected a()Lcom/bytedance/services/apm/api/IHttpService;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getHttpService()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    return-object v0
.end method

.method protected b()Lcom/bytedance/services/apm/api/e;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->getEncrypt()Lcom/bytedance/services/apm/api/e;

    move-result-object v0

    return-object v0
.end method

.method protected c()Lcom/bytedance/apm6/service/encrypt/a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/a$1$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/a$1$1;-><init>(Lcom/bytedance/apm6/a$1;)V

    return-object v0
.end method

.method protected d()Lcom/bytedance/apm6/consumer/slardar/h;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/a$1$2;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/a$1$2;-><init>(Lcom/bytedance/apm6/a$1;)V

    return-object v0
.end method

.method protected e()Lcom/bytedance/apm6/memory/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/c;-><init>()V

    return-object v0
.end method

.method protected f()Lcom/bytedance/apm6/memory/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/b;

    invoke-direct {v0}, Lcom/bytedance/apm6/b;-><init>()V

    return-object v0
.end method

.method protected g()Lcom/bytedance/apm6/service/device/a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/a$1$3;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/a$1$3;-><init>(Lcom/bytedance/apm6/a$1;)V

    return-object v0
.end method

.method public getAid()I
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getAid()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getAppVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getChannel()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/a$1;->a:Landroid/content/Context;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDynamicHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    invoke-super {p0}, Lcom/bytedance/apm6/hub/b;->getDynamicHeaderExtras()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getManifestVersionCode()I
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getManifestVersionCode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getParamsExtras()Ljava/util/Map;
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

    invoke-static {}, Lcom/bytedance/apm/c;->getParamsExtras()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getReleaseBuild()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getReleaseBuild()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getSession()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStableHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getStaticHeaderExtras()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUid()J
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getUid()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getUpdateVersionCode()I
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getUpdateVersionCode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getVersionCode()I
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getUpdateVersionCode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getParams()Lcom/bytedance/apm/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/g;->getVersionName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
