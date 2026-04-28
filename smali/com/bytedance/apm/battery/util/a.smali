.class public Lcom/bytedance/apm/battery/util/a;
.super Ljava/lang/Object;
.source "BatteryUtils.java"


# static fields
.field static a:Landroid/os/BatteryManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)V
    .locals 1

    const-string v0, "batterymanager"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    sput-object p0, Lcom/bytedance/apm/battery/util/a;->a:Landroid/os/BatteryManager;

    return-void
.end method

.method public static getCurrentNow(Landroid/content/Context;)J
    .locals 2

    invoke-static {p0}, Lcom/bytedance/apm/battery/util/a;->a(Landroid/content/Context;)V

    sget-object p0, Lcom/bytedance/apm/battery/util/a;->a:Landroid/os/BatteryManager;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static isCharging(Landroid/content/Context;)Z
    .locals 3

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method
