.class public Lcom/ss/bytertc/engine/MultiRoomConfig;
.super Ljava/lang/Object;
.source "MultiRoomConfig.java"


# instance fields
.field public isAutoSubscribeAudio:Z

.field public isAutoSubscribeVideo:Z

.field public profile:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

.field public remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;ZZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;

    iput-object p1, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->profile:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeAudio:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeVideo:Z

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;ZZLcom/ss/bytertc/engine/data/RemoteVideoConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->profile:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeAudio:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeVideo:Z

    iput-object p4, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;

    return-void
.end method


# virtual methods
.method public getProfile()I
    .locals 3

    sget-object v0, Lcom/ss/bytertc/engine/MultiRoomConfig$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    iget-object v1, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->profile:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v2

    :cond_1
    return v1

    :cond_2
    return v2

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method public getRemoteVideoConfigFrameRateRation()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getFrameRateRation()Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->value()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getRemoteVideoConfigHeight()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getHeight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getRemoteVideoConfigWidth()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->remoteVideoConfig:Lcom/ss/bytertc/engine/data/RemoteVideoConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getWidth()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isAutoSubscribeAudio()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeAudio:Z

    return v0
.end method

.method public isAutoSubscribeVideo()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/MultiRoomConfig;->isAutoSubscribeVideo:Z

    return v0
.end method
