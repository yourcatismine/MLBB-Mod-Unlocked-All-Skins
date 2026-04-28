.class public Lcom/bytedance/apm/data/type/c;
.super Ljava/lang/Object;
.source "EventData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field public category:Lorg/json/JSONObject;

.field public extrJson:Lorg/json/JSONObject;

.field public isUploadImmediately:Z

.field public metric:Lorg/json/JSONObject;

.field public serviceName:Ljava/lang/String;

.field public status:I

.field public value:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/c;->serviceName:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/data/type/c;->status:I

    iput-object p3, p0, Lcom/bytedance/apm/data/type/c;->value:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/data/type/c;->category:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/data/type/c;->metric:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/c;->serviceName:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/data/type/c;->status:I

    iput-object p3, p0, Lcom/bytedance/apm/data/type/c;->value:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/data/type/c;->category:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/data/type/c;->metric:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    iput-boolean p7, p0, Lcom/bytedance/apm/data/type/c;->isUploadImmediately:Z

    return-void
.end method


# virtual methods
.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "service_monitor"

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "service_monitor"

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 0

    iget-object p1, p0, Lcom/bytedance/apm/data/type/c;->serviceName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getServiceSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/data/type/c;->isUploadImmediately:Z

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string v1, "log_type"

    const-string v2, "service_monitor"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string v1, "service"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/c;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string v1, "status"

    iget v2, p0, Lcom/bytedance/apm/data/type/c;->status:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->value:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string/jumbo v2, "value"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->category:Lorg/json/JSONObject;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string v2, "category"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->metric:Lorg/json/JSONObject;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;

    const-string v2, "metric"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/data/type/c;->extrJson:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
