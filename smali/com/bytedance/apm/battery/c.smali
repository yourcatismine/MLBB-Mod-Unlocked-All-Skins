.class public Lcom/bytedance/apm/battery/c;
.super Lcom/bytedance/apm/perf/a;
.source "BatteryTemperatureCollector.java"


# static fields
.field private static final c:Ljava/lang/String; = "TemperatureCollector"


# instance fields
.field private d:Landroid/content/BroadcastReceiver;

.field private e:Landroid/content/IntentFilter;

.field private f:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    const-string v0, "battery"

    iput-object v0, p0, Lcom/bytedance/apm/battery/c;->a:Ljava/lang/String;

    return-void
.end method

.method private g()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/c;->f:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/battery/c;->d:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/bytedance/apm/battery/c;->e:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/c;->f:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private h()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/c;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/battery/c;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/c;->f:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->a(Lorg/json/JSONObject;)V

    const-string v0, "temperature_enable_upload"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, p0, Lcom/bytedance/apm/battery/c;->b:Z

    return-void
.end method

.method protected a()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected b()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onBackground(Landroid/app/Activity;)V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/c;->h()V

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onFront(Landroid/app/Activity;)V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/c;->g()V

    return-void
.end method

.method protected onInit()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/battery/BatteryTemperatureCollector$1;-><init>(Lcom/bytedance/apm/battery/c;)V

    iput-object v0, p0, Lcom/bytedance/apm/battery/c;->d:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/battery/c;->e:Landroid/content/IntentFilter;

    return-void
.end method
