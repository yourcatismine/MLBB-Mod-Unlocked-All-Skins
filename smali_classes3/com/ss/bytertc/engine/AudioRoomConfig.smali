.class public Lcom/ss/bytertc/engine/AudioRoomConfig;
.super Ljava/lang/Object;
.source "AudioRoomConfig.java"


# instance fields
.field public isAutoSubscribeAudio:Z

.field public profile:Lcom/ss/bytertc/engine/type/ChannelProfile;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/type/ChannelProfile;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/AudioRoomConfig;->profile:Lcom/ss/bytertc/engine/type/ChannelProfile;

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/AudioRoomConfig;->isAutoSubscribeAudio:Z

    return-void
.end method


# virtual methods
.method public getProfile()I
    .locals 3

    sget-object v0, Lcom/ss/bytertc/engine/AudioRoomConfig$1;->$SwitchMap$com$ss$bytertc$engine$type$ChannelProfile:[I

    iget-object v1, p0, Lcom/ss/bytertc/engine/AudioRoomConfig;->profile:Lcom/ss/bytertc/engine/type/ChannelProfile;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/type/ChannelProfile;->ordinal()I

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

.method public isAutoSubscribeAudio()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/AudioRoomConfig;->isAutoSubscribeAudio:Z

    return v0
.end method
