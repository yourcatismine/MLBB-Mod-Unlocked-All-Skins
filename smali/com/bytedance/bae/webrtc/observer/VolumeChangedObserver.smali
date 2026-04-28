.class public Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;
.super Ljava/lang/Object;
.source "VolumeChangedObserver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;,
        Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final EXTRA_VOLUME_STREAM_TYPE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"

.field private static final STREAM_BLUETOOTH_SCO:I = 0x6

.field private static final TAG:Ljava/lang/String; = "VolumeChangedObserver"

.field private static final VOLUME_CHANGED_ACTION:Ljava/lang/String; = "android.media.VOLUME_CHANGED_ACTION"


# instance fields
.field private mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

.field private onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->registerVolumeChangeAction()V

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;)Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    return-object p0
.end method

.method private registerVolumeChangeAction()V
    .locals 3

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "VolumeChangedObserver"

    const-string v1, "context is null. unable to register broadcast receiver."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    invoke-direct {v1, p0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;-><init>(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;)V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private unregisterReceiver()V
    .locals 5

    const-string v0, "unregisterReceiver failed. msg: "

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    if-eqz v3, :cond_0

    invoke-virtual {v2, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    if-eqz v0, :cond_1

    :goto_0
    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    :cond_1
    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v2

    :try_start_1
    const-string v3, "VolumeChangedObserver"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    if-eqz v0, :cond_1

    goto :goto_0

    :goto_1
    return-void

    :goto_2
    iget-object v2, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    if-eqz v2, :cond_2

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    :cond_2
    iput-object v1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->mVolumeBroadcastReceiver:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public release()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->unregisterReceiver()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->onVolumeChangedListener:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    return-void
.end method
