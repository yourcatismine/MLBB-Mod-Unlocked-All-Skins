.class public final Lcom/bytedance/apm6/commonevent/model/a;
.super Ljava/lang/Object;
.source "CommonEvent.java"

# interfaces
.implements Lcom/bytedance/apm6/monitor/c;


# static fields
.field public static final LOG_TYPE:Ljava/lang/String; = "service_monitor"


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:Lorg/json/JSONObject;

.field private d:Lorg/json/JSONObject;

.field private e:Lorg/json/JSONObject;

.field private f:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/commonevent/model/a;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm6/commonevent/model/a;->b:I

    iput-object p3, p0, Lcom/bytedance/apm6/commonevent/model/a;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm6/commonevent/model/a;->d:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm6/commonevent/model/a;->e:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/bytedance/apm6/commonevent/model/a;->f:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public getCategory()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->d:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getExtraJson()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->f:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getLogType()Ljava/lang/String;
    .locals 1

    const-string v0, "service_monitor"

    return-object v0
.end method

.method public getMetric()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->e:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getServiceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->b:I

    return v0
.end method

.method public getValue()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->c:Lorg/json/JSONObject;

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/commonevent/model/a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public toJsonObject()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getExtraJson()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    const-string v1, "log_type"

    const-string v2, "service_monitor"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "service"

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "status"

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getStatus()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getValue()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string/jumbo v1, "value"

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getValue()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getCategory()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v1, "category"

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getCategory()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getMetric()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_3

    const-string v1, "metric"

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getMetric()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-object v0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "APM-CommonEvent"

    const-string v2, "toJsonObject Error."

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CommonEvent{serviceName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/commonevent/model/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
