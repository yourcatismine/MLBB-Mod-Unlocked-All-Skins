.class Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;
.super Ljava/lang/Object;
.source "BatteryTemperatureCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:F

.field final synthetic b:F

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;FFLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->d:Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;

    iput p2, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->a:F

    iput p3, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->b:F

    iput-object p4, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "battery_temperature"

    iget v1, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->a:F

    float-to-double v1, v1

    invoke-virtual {v6, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v0, "remaining_energy"

    iget v1, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->b:F

    float-to-double v1, v1

    invoke-virtual {v6, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "scene"

    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1$1;->c:Ljava/lang/String;

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v7, Lcom/bytedance/apm/data/type/f;

    const-string v1, "temperature"

    const-string v2, ""

    const/4 v5, 0x0

    move-object v0, v7

    move-object v3, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    invoke-static {}, Lcom/bytedance/apm/logging/a;->isFeedbackALogEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TemperatureCollector"

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
