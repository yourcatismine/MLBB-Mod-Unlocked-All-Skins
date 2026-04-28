.class Lcom/bytedance/apm/doctor/c$2;
.super Ljava/lang/Object;
.source "DoctorManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/doctor/c;->onDataEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/util/List;

.field final synthetic d:Lcom/bytedance/apm/doctor/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/doctor/c;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/doctor/c$2;->d:Lcom/bytedance/apm/doctor/c;

    iput-object p2, p0, Lcom/bytedance/apm/doctor/c$2;->a:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/bytedance/apm/doctor/c$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/doctor/c$2;->c:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTaskName()Ljava/lang/String;
    .locals 1

    const-string v0, "doctor"

    return-object v0
.end method

.method public getTaskType()Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/doctor/c$2;->a:Lorg/json/JSONObject;

    const-string v1, "DATA_DOCTOR"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/doctor/c$2;->b:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "DATA_ID"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm/doctor/c$2;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/doctor/c$a;

    iget-object v3, p0, Lcom/bytedance/apm/doctor/c$2;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/doctor/c$2;->a:Lorg/json/JSONObject;

    invoke-interface {v2, v0, v3, v4}, Lcom/bytedance/apm/doctor/c$a;->onDataEvent(ILjava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method
