.class Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;
.super Landroid/media/AudioManager$AudioRecordingCallback;
.source "WebRtcAudioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/WebRtcAudioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AudioManagerRecordingCallback"
.end annotation


# instance fields
.field private manager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

.field final synthetic this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;


# direct methods
.method constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-direct {p0}, Landroid/media/AudioManager$AudioRecordingCallback;-><init>()V

    iput-object p2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->manager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    return-void
.end method


# virtual methods
.method public onRecordingConfigChanged(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioRecordingConfiguration;",
            ">;)V"
        }
    .end annotation

    invoke-super {p0, p1}, Landroid/media/AudioManager$AudioRecordingCallback;->onRecordingConfigChanged(Ljava/util/List;)V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioRecordingConfiguration;

    new-instance v4, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;

    iget-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Lcom/bytedance/bae/webrtc/WebRtcAudioManager$1;)V

    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->getClientAudioSessionId()I

    move-result v5

    invoke-static {v4, v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->access$102(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I

    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->getClientAudioSource()I

    move-result v5

    invoke-static {v4, v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->access$202(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v6, -0x1

    const/16 v7, 0x1d

    if-lt v5, v7, :cond_0

    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->getAudioSource()I

    move-result v5

    goto :goto_1

    :cond_0
    const/4 v5, -0x1

    :goto_1
    invoke-static {v4, v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->access$302(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v7, :cond_2

    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->isClientSilenced()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :cond_2
    :goto_2
    invoke-static {v4, v6}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->access$402(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->manager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    monitor-enter p1

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$500(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_5

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$600(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-static {v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$600(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$500(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$700(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;[Ljava/lang/Object;J)V

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$AudioManagerRecordingCallback;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-static {v1, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->access$602(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Ljava/util/Set;)Ljava/util/Set;

    :cond_5
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method
