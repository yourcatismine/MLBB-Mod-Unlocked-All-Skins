.class public Lcom/bytedance/apm/data/type/b;
.super Ljava/lang/Object;
.source "CommonLogData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field public isSaveDBImmediate:Z

.field public logJson:Lorg/json/JSONObject;

.field public logType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/b;->logType:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/data/type/b;->logJson:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lcom/bytedance/apm/data/type/b;->isSaveDBImmediate:Z

    return-void
.end method


# virtual methods
.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/b;->logType:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "common_log"

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 0

    iget-object p1, p0, Lcom/bytedance/apm/data/type/b;->logType:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/data/type/b;->isSaveDBImmediate:Z

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/data/type/b;->logJson:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    :try_start_0
    const-string v1, "log_type"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/b;->logType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/b;->logJson:Lorg/json/JSONObject;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
