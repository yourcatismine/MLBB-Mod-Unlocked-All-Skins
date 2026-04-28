.class Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "VolumeChangedObserver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VolumeBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;


# direct methods
.method constructor <init>(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;->this$0:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$VolumeBroadcastReceiver;->this$0:Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;

    invoke-static {p1}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->access$000(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;)Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    if-eqz p2, :cond_1

    const/4 v0, 0x6

    if-ne p2, v0, :cond_2

    :cond_1
    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    invoke-static {p1}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;->access$000(Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver;)Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;

    move-result-object p1

    invoke-virtual {v0, p2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    invoke-interface {p1, p2, v0}, Lcom/bytedance/bae/webrtc/observer/VolumeChangedObserver$OnVolumeChangedListener;->onVolumeChanged(II)V

    :cond_2
    return-void
.end method
