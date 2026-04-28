.class public Lcom/bytedance/watson/assist/core/battery/a;
.super Lcom/bytedance/watson/assist/core/b;
.source "BatteryInfoManager.java"


# static fields
.field private static final c:J = 0x1388L


# instance fields
.field private d:Landroid/os/PowerManager;

.field private e:Landroid/os/BatteryManager;

.field private f:Z

.field private g:I

.field private h:I

.field private i:F

.field private j:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/watson/assist/core/b;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->f:Z

    const/4 p2, -0x1

    iput p2, p0, Lcom/bytedance/watson/assist/core/battery/a;->g:I

    iput p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->h:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->i:F

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->j:J

    iget-object p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->a:Landroid/content/Context;

    const-string p2, "power"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->d:Landroid/os/PowerManager;

    iget-object p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->a:Landroid/content/Context;

    const-string p2, "batterymanager"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/BatteryManager;

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/battery/a;->e:Landroid/os/BatteryManager;

    return-void
.end method

.method private a()I
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->d:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private b()V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/watson/assist/core/battery/a;->j:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v6, v2, v4

    if-ltz v6, :cond_3

    :cond_0
    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->j:J

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->a:Landroid/content/Context;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/watson/assist/core/battery/a;->g:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/battery/a;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    iput-boolean v1, p0, Lcom/bytedance/watson/assist/core/battery/a;->f:Z

    const-string v1, "level"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/watson/assist/core/battery/a;->h:I

    const-string v1, "temperature"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_3

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->i:F

    :cond_3
    return-void
.end method

.method private c()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->e:Landroid/os/BatteryManager;

    invoke-virtual {v0}, Landroid/os/BatteryManager;->isCharging()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getBatteryLevel()I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/battery/a;->b()V

    iget v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->h:I

    return v0
.end method

.method public getBatteryTemperature()F
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/battery/a;->b()V

    iget v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->i:F

    return v0
.end method

.method public isCharging()Z
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/battery/a;->b()V

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/core/battery/a;->f:Z

    return v0
.end method

.method public isPowerSaveMode()I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/battery/a;->a()I

    move-result v0

    return v0
.end method
