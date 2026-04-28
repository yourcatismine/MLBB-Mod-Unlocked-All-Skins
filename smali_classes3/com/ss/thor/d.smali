.class public Lcom/ss/thor/d;
.super Ljava/lang/Object;
.source "ThorUtils.java"


# static fields
.field private static a:Landroid/os/BatteryManager;

.field private static b:Landroid/content/IntentFilter;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ss/thor/d;->b:Landroid/content/IntentFilter;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)Landroid/os/BatteryManager;
    .locals 3

    sget-object v0, Lcom/ss/thor/d;->a:Landroid/os/BatteryManager;

    if-nez v0, :cond_2

    const-class v0, Lcom/ss/thor/d;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/thor/d;->a:Landroid/os/BatteryManager;

    if-nez v1, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-ge v1, v2, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v1, "batterymanager"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    sput-object p0, Lcom/ss/thor/d;->a:Landroid/os/BatteryManager;

    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_0
    sget-object p0, Lcom/ss/thor/d;->a:Landroid/os/BatteryManager;

    return-object p0
.end method

.method public static getCapacity(Landroid/content/Context;)J
    .locals 2

    invoke-static {p0}, Lcom/ss/thor/d;->a(Landroid/content/Context;)Landroid/os/BatteryManager;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getEnergy(Landroid/content/Context;)D
    .locals 4

    invoke-static {p0}, Lcom/ss/thor/d;->a(Landroid/content/Context;)Landroid/os/BatteryManager;

    move-result-object p0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public static getGalvanicAvg(Landroid/content/Context;)F
    .locals 2

    invoke-static {p0}, Lcom/ss/thor/d;->a(Landroid/content/Context;)Landroid/os/BatteryManager;

    move-result-object p0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    long-to-float p0, v0

    invoke-static {}, Lcom/ss/thor/e;->isSihi()Z

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    if-nez v0, :cond_3

    invoke-static {}, Lcom/ss/thor/e;->isSamsung()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ss/thor/e;->isOppo()Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x461c4000    # 10000.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_1

    div-float/2addr p0, v1

    :cond_1
    return p0

    :cond_2
    div-float/2addr p0, v1

    return p0

    :cond_3
    :goto_0
    const v0, -0x34e76980    # -1.0E7f

    cmpg-float v0, p0, v0

    if-ltz v0, :cond_6

    const v0, 0x4b189680    # 1.0E7f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_4

    goto :goto_1

    :cond_4
    const v0, -0x39e3c000    # -10000.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_5

    div-float/2addr p0, v1

    :cond_5
    neg-float p0, p0

    return p0

    :cond_6
    :goto_1
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public static getGalvanicNow(Landroid/content/Context;)F
    .locals 2

    invoke-static {p0}, Lcom/ss/thor/d;->a(Landroid/content/Context;)Landroid/os/BatteryManager;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    long-to-float p0, v0

    const v0, -0x34e76980    # -1.0E7f

    cmpg-float v0, p0, v0

    if-ltz v0, :cond_6

    const v0, 0x4b189680    # 1.0E7f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/ss/thor/e;->isSihi()Z

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    if-nez v0, :cond_4

    invoke-static {}, Lcom/ss/thor/e;->isSamsung()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/ss/thor/e;->isOppo()Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x461c4000    # 10000.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_2

    div-float/2addr p0, v1

    :cond_2
    return p0

    :cond_3
    div-float/2addr p0, v1

    return p0

    :cond_4
    :goto_0
    const v0, -0x39e3c000    # -10000.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_5

    div-float/2addr p0, v1

    :cond_5
    neg-float p0, p0

    return p0

    :cond_6
    :goto_1
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public static getUseBattery(Landroid/content/Context;)D
    .locals 4

    invoke-static {p0}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result p0

    float-to-double v0, p0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide v2, 0x40ac200000000000L    # 3600.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public static getVoltage(Landroid/content/Context;)F
    .locals 2

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const-string/jumbo v0, "voltage"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p0, v0

    return p0
.end method
