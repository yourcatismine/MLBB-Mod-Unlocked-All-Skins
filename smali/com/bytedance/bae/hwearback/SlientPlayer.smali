.class public Lcom/bytedance/bae/hwearback/SlientPlayer;
.super Ljava/lang/Object;
.source "SlientPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SlientPlayer"


# instance fields
.field private mAudioFormat:I

.field private mChannelConfig:I

.field private mIsPlaying:Z

.field private mPlaybackThread:Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

.field private mSampleRate:I

.field private mTrack:Landroid/media/AudioTrack;

.field private mTrackBufSize:I


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mTrack:Landroid/media/AudioTrack;

    const v0, 0xac44

    iput v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mSampleRate:I

    const/16 v1, 0xc

    iput v1, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mChannelConfig:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mAudioFormat:I

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mIsPlaying:Z

    invoke-static {v0, v1, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mTrackBufSize:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SlientPlayer: playBufSize = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mTrackBufSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlientPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/bae/hwearback/SlientPlayer;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mSampleRate:I

    return p0
.end method

.method static synthetic access$100(Lcom/bytedance/bae/hwearback/SlientPlayer;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mChannelConfig:I

    return p0
.end method

.method static synthetic access$200(Lcom/bytedance/bae/hwearback/SlientPlayer;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mAudioFormat:I

    return p0
.end method

.method static synthetic access$300(Lcom/bytedance/bae/hwearback/SlientPlayer;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mTrackBufSize:I

    return p0
.end method


# virtual methods
.method public isPlaying()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mIsPlaying:Z

    return v0
.end method

.method public play()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mIsPlaying:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "SlientPlayer"

    const-string v1, "play"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mPlaybackThread:Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mIsPlaying:Z

    new-instance v0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;-><init>(Lcom/bytedance/bae/hwearback/SlientPlayer;)V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mPlaybackThread:Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->start()V

    :cond_1
    return-void
.end method

.method public stop()V
    .locals 2

    const-string v0, "SlientPlayer"

    const-string v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mPlaybackThread:Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mIsPlaying:Z

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->closeThread()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer;->mPlaybackThread:Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;

    :cond_0
    return-void
.end method
