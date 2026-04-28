.class public Lcom/bytedance/apm/data/type/a;
.super Ljava/lang/Object;
.source "ApiData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field public apiType:Ljava/lang/String;

.field public duration:J

.field public extJson:Lorg/json/JSONObject;

.field public sendIp:Ljava/lang/String;

.field public sendTime:J

.field public sendUrl:Ljava/lang/String;

.field public status:I

.field public traceCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/a;->apiType:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm/data/type/a;->duration:J

    iput-wide p4, p0, Lcom/bytedance/apm/data/type/a;->sendTime:J

    iput-object p6, p0, Lcom/bytedance/apm/data/type/a;->sendUrl:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/apm/data/type/a;->sendIp:Ljava/lang/String;

    iput-object p8, p0, Lcom/bytedance/apm/data/type/a;->traceCode:Ljava/lang/String;

    iput p9, p0, Lcom/bytedance/apm/data/type/a;->status:I

    if-nez p10, :cond_0

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    iput-object p10, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    :goto_0
    return-void
.end method


# virtual methods
.method public appendConsumeType(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    const-string v1, "net_consume_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method public appendFront(Z)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    const-string v1, "front"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method public appendLaunchTraceInfo()V
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "trace_base"

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    const-string v2, "relate_start_trace"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 7

    iget-object v0, p0, Lcom/bytedance/apm/data/type/a;->apiType:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "log_type"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/a;->apiType:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "duration"

    iget-wide v3, p0, Lcom/bytedance/apm/data/type/a;->duration:J

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "uri"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/a;->sendUrl:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v2, p0, Lcom/bytedance/apm/data/type/a;->sendTime:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    const-string v4, "timestamp"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    const-string v2, "status"

    iget v3, p0, Lcom/bytedance/apm/data/type/a;->status:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/apm/data/type/a;->sendIp:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "ip"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/a;->sendIp:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v2, p0, Lcom/bytedance/apm/data/type/a;->traceCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "trace_code"

    if-nez v2, :cond_3

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/apm/data/type/a;->traceCode:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_3
    const-string v2, ""

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-object v0

    :catch_0
    return-object v1
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
