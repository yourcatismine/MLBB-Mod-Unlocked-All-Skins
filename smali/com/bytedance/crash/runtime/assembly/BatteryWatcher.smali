.class Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;
.super Ljava/lang/Object;
.source "BatteryWatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$BatteryBroadcastReceiver;
    }
.end annotation


# instance fields
.field private a:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$1;-><init>(Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;->a:I

    return p1
.end method

.method private a(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$BatteryBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$BatteryBroadcastReceiver;-><init>(Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher$1;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;->a(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getBatterLevel()I
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;->a:I

    return v0
.end method
