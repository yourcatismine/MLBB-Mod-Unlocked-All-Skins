.class final Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;
.super Ljava/lang/Object;
.source "WebRtcAudioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/WebRtcAudioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NativeRecordCallbackInfo"
.end annotation


# instance fields
.field private audio_session_id:I

.field private audio_source:I

.field private client_audio_source:I

.field private is_client_silenced:I

.field final synthetic this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;


# direct methods
.method private constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_session_id:I

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->client_audio_source:I

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_source:I

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->is_client_silenced:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;Lcom/bytedance/bae/webrtc/WebRtcAudioManager$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V

    return-void
.end method

.method static synthetic access$102(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_session_id:I

    return p1
.end method

.method static synthetic access$202(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->client_audio_source:I

    return p1
.end method

.method static synthetic access$302(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_source:I

    return p1
.end method

.method static synthetic access$402(Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->is_client_silenced:I

    return p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    check-cast p1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_session_id:I

    iget v3, p1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_session_id:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->client_audio_source:I

    iget v3, p1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->client_audio_source:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_source:I

    iget v3, p1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_source:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->is_client_silenced:I

    iget p1, p1, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->is_client_silenced:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_session_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->client_audio_source:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->audio_source:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeRecordCallbackInfo;->is_client_silenced:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
