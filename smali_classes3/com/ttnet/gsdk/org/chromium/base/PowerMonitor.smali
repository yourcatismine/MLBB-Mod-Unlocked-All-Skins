.class public Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;
.super Ljava/lang/Object;
.source "PowerMonitor.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor$AppStateListener;


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;,
        Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static CRONET_ACTION_BACK:Ljava/lang/String; = null

.field private static CRONET_ACTION_FORE:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String; = "PowerMonitor"

.field private static final TIME_TO_ENTER_SAME_STATE:J = 0x2710L

.field private static WSCHANNEL_ACTION_BACK:Ljava/lang/String;

.field private static WSCHANNEL_ACTION_FORE:Ljava/lang/String;

.field private static mLifeCycleMonitor:Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;

.field private static mListenAppStateIndependently:Z

.field private static sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

.field private static sPackageName:Ljava/lang/String;

.field private static sReceiveBackAction:J

.field private static sReceiveForeAction:J

.field private static sReceiver:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;


# instance fields
.field private mIsBatteryPower:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mLifeCycleMonitor:Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_FORE:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_FORE:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()J
    .locals 2

    sget-wide v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiveForeAction:J

    return-wide v0
.end method

.method static synthetic access$202(J)J
    .locals 0

    sput-wide p0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiveForeAction:J

    return-wide p0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_BACK:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_BACK:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500()J
    .locals 2

    sget-wide v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiveBackAction:J

    return-wide v0
.end method

.method static synthetic access$502(J)J
    .locals 0

    sput-wide p0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiveBackAction:J

    return-wide p0
.end method

.method static synthetic access$600(Z)V
    .locals 0

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->onBatteryChargingChanged(Z)V

    return-void
.end method

.method public static create()V
    .locals 4

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    invoke-direct {v1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;-><init>()V

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "plugged"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    invoke-static {v3}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->onBatteryChargingChanged(Z)V

    :cond_2
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$1;

    invoke-direct {v2}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$1;-><init>()V

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".cronet.APP_BACKGROUND"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_BACK:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".cronet.APP_FOREGROUND"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_FORE:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".wschannel.APP_BACKGROUND"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_BACK:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".wschannel.APP_FOREGROUND"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_FORE:Ljava/lang/String;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/TTProcessUtils;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_4

    sget-boolean v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mListenAppStateIndependently:Z

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    new-instance v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;

    invoke-direct {v1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;-><init>()V

    sput-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiver:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_BACK:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_FORE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_BACK:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->WSCHANNEL_ACTION_FORE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sReceiver:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_1

    :cond_4
    :goto_0
    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_5

    check-cast v0, Landroid/app/Application;

    sget-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mLifeCycleMonitor:Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    invoke-virtual {v1, v2}, Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;->setAppStateChangedListener(Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor$AppStateListener;)V

    sget-object v1, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mLifeCycleMonitor:Lcom/ttnet/gsdk/org/chromium/base/TTLifeCycleMonitor;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public static createForTests()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    return-void
.end method

.method private static getRemainingBatteryCapacity()I
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->create()V

    :cond_1
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->getRemainingBatteryCapacityImpl()I

    move-result v0

    return v0
.end method

.method private static getRemainingBatteryCapacityImpl()I
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "batterymanager"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    return v0
.end method

.method private static isBatteryPower()Z
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->create()V

    :cond_0
    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    iget-boolean v0, v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mIsBatteryPower:Z

    return v0
.end method

.method private static onBatteryChargingChanged(Z)V
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;

    iput-boolean p0, v0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mIsBatteryPower:Z

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object p0

    invoke-interface {p0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onBatteryChargingChanged()V

    return-void
.end method

.method public static setListenAppStateIndependently(Z)V
    .locals 0

    sput-boolean p0, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->mListenAppStateIndependently:Z

    return-void
.end method


# virtual methods
.method public onEnterToBackground()V
    .locals 3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/TTProcessUtils;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_BACK:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_1
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onSuspend()V

    return-void
.end method

.method public onEnterToForeground()V
    .locals 3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/TTProcessUtils;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->CRONET_ACTION_FORE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->sPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_1
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onResume()V

    return-void
.end method

.method public onInstantEnterToBackground()V
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onInstantSuspend()V

    return-void
.end method

.method public onInstantEnterToForeground()V
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onInstantResume()V

    return-void
.end method
