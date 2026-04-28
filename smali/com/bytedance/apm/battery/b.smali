.class public Lcom/bytedance/apm/battery/b;
.super Lcom/bytedance/apm/perf/a;
.source "BatteryEnergyTimerCollector.java"


# static fields
.field private static c:I = 0xa


# instance fields
.field private d:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    const-string v0, "battery"

    iput-object v0, p0, Lcom/bytedance/apm/battery/b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const-string v0, "energy_enable"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v2, 0x1

    :cond_0
    iput-boolean v2, p0, Lcom/bytedance/apm/battery/b;->d:Z

    return-void
.end method

.method protected a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/b;->d:Z

    return v0
.end method

.method protected b()J
    .locals 2

    const-wide/32 v0, 0x493e0

    return-wide v0
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onBackground(Landroid/app/Activity;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onFront(Landroid/app/Activity;)V

    iget-boolean p1, p0, Lcom/bytedance/apm/battery/b;->d:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 8

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/b;->d:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/b;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/battery/util/a;->isCharging(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result v0

    sget v1, Lcom/bytedance/apm/battery/b;->c:I

    int-to-float v1, v1

    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    return-void

    :cond_2
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "timing_current"

    float-to-double v2, v0

    invoke-virtual {v5, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "scene"

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lcom/bytedance/apm/data/type/f;

    const-string v3, "battery"

    const-string v4, ""

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/battery/b;->a(Lcom/bytedance/apm/data/type/f;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_0
    return-void
.end method
