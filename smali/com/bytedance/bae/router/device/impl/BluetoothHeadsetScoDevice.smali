.class public Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.source "BluetoothHeadsetScoDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final BLUETOOTH_SCO_CONNECT_CHECK_MAX_RETRY_TIMES:I = 0x3

.field private static final BLUETOOTH_SCO_CONNECT_CHECK_TIME_GAP:I = 0xfa0

.field private static final TAG:Ljava/lang/String; = "BluetoothHeadsetDevice"


# instance fields
.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

.field private final mBluetoothSCOConnectionCheckerRunnable:Ljava/lang/Runnable;

.field private mBluetoothScoConnectCheckTimes:I

.field private mBluetoothScoConnected:Z

.field private mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field private mHandler:Landroid/os/Handler;

.field private mPhoneBluetoothClosed:Z


# direct methods
.method public static synthetic $r8$lambda$-VqOcoB2wBTmotWXIQAJh-tZW1c(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->bluetoothSCOConnectionCheck()V

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    new-instance p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$$ExternalSyntheticLambda0;-><init>(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    iput-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothSCOConnectionCheckerRunnable:Ljava/lang/Runnable;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mPhoneBluetoothClosed:Z

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->initHandler()V

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->initBluetoothHeadset()V

    return-void
.end method

.method static synthetic access$002(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mPhoneBluetoothClosed:Z

    return p1
.end method

.method static synthetic access$102(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    return-object p1
.end method

.method static synthetic access$200(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->registerReceiver()V

    return-void
.end method

.method static synthetic access$300(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOnline(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic access$400(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onScoDisconnected()V

    return-void
.end method

.method static synthetic access$500(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method static synthetic access$600(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onScoConnected()V

    return-void
.end method

.method private bluetoothSCOConnectionCheck()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BluetoothHeadsetDevice: bluetoothSCOConnectionCheck: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothHeadsetDevice"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothSCOConnectionCheckerRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v2, -0x3

    const-string v3, "time out for check sco while startBluetoothSco."

    invoke-interface {v0, v2, v3}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    iput v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->retryStartBluetoothSco()V

    :goto_0
    return-void
.end method

.method private checkPermission(Landroid/content/Context;)Z
    .locals 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, " targetVersion:"

    const-string v5, "BluetoothHeadsetDevice"

    const/16 v6, 0x1f

    if-lt v0, v6, :cond_1

    if-lt v1, v6, :cond_1

    const-string v6, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {p1, v6}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "permission android.permission.BLUETOOTH_CONNECT not be granted. osVersion:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "permission android.permission.BLUETOOTH_CONNECT granted. osVersion:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_1
    const-string v6, "android.permission.BLUETOOTH"

    invoke-virtual {p1, v6}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "permission android.permission.BLUETOOTH not be granted. osVersion:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "permission android.permission.BLUETOOTH granted. osVersion:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method private createServiceListener()Landroid/bluetooth/BluetoothProfile$ServiceListener;
    .locals 1

    new-instance v0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;-><init>(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    return-object v0
.end method

.method private initBluetoothHeadset()V
    .locals 6

    const-string v0, "BluetoothHeadsetDevice"

    const-string v1, "BluetoothHeadsetDevice: initBluetoothHeadset finished. res: "

    :try_start_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, v2}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->checkPermission(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    :cond_1
    iget-object v3, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    if-eqz v3, :cond_2

    const-string v1, "BluetoothHeadsetDevice: BluetoothServiceListener has already initialized."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    iput-object v3, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v3, :cond_3

    const-string v1, "BluetoothHeadsetDevice: BluetoothAdapter get failed."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->createServiceListener()Landroid/bluetooth/BluetoothProfile$ServiceListener;

    move-result-object v3

    iput-object v3, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    iget-object v4, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v5, 0x1

    invoke-virtual {v4, v2, v3, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    move-result v2

    iget-object v3, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v3

    const/4 v4, 0x2

    if-ne v4, v3, :cond_4

    const-string v3, "bluetooth-headset"

    invoke-direct {p0, v3}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOnline(Ljava/lang/String;)V

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "BluetoothHeadsetDevice: initBluetoothHeadset Error"

    invoke-static {v0, v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private initHandler()V
    .locals 3

    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v1, -0x5

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    goto :goto_1

    :cond_2
    :goto_0
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    :goto_1
    return-void
.end method

.method private onDeviceOnline(Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    if-eqz p1, :cond_0

    const-string p1, "bluetooth-headset"

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->setCurrentDevice(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOnline()V

    :cond_0
    return-void
.end method

.method private onDeviceOnline(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->setCurrentDevice(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOnline()V

    :cond_0
    return-void
.end method

.method private onScoConnected()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->devicePlugged()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onBluetoothScoConnected()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    return-void
.end method

.method private onScoDisconnected()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothSCOConnectionCheckerRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onBluetoothScoDisconnected()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mPhoneBluetoothClosed:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->unregisterReceiver()V

    :cond_2
    return-void
.end method

.method private retryStartBluetoothSco()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->startBluetoothSco()V

    return-void
.end method

.method private startBluetoothSco()V
    .locals 4

    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/media/AudioManager;->startBluetoothSco()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothSCOConnectionCheckerRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method


# virtual methods
.method public activeDevice()V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->devicePlugged()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setWiredHeadsetOn(Z)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->startBluetoothSco()V

    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v1, -0x4

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return-void
.end method

.method protected afterRegisterReceiver(Landroid/content/Intent;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "android.media.extra.SCO_AUDIO_STATE"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onScoConnected()V

    goto :goto_0

    :cond_1
    const-string p1, "BluetoothHeadsetDevice"

    const-string v0, "BluetoothHeadsetDevice: init BluetoothDevice sco not connected."

    invoke-static {p1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected getIntentFilter()Landroid/content/IntentFilter;
    .locals 2

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method protected onDeviceOffline()V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->devicePlugged()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onBluetoothHeadsetOffline()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->setCurrentDevice(Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    const-string v0, "BluetoothHeadsetDevice"

    const-string v1, "BluetoothHeadsetDevice: device not plugged."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onDeviceOnline()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onBluetoothHeadsetOnline()V

    return-void
.end method

.method protected prepareForBroadcastReceiver()V
    .locals 1

    new-instance v0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->setBroadcastReceiver(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;)V

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->setIntentFilter()V

    return-void
.end method

.method public release()V
    .locals 5

    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v0, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V

    iput-object v2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    if-eqz v0, :cond_2

    iput-object v2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-eqz v0, :cond_3

    iput-object v2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    iput-object v2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mHandler:Landroid/os/Handler;

    :cond_4
    iput v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnectCheckTimes:I

    iput-boolean v1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->mBluetoothScoConnected:Z

    invoke-super {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->release()V

    const-string v0, "BluetoothHeadsetDevice"

    const-string v1, "BluetoothHeadsetDevice: release finished."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
