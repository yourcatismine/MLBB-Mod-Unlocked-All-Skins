.class public Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;
.super Ljava/lang/Object;
.source "MultiVideoFrameWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;
    }
.end annotation


# instance fields
.field private final frameType:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

.field private final videoFrame:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->videoFrame:Ljava/lang/Object;

    sget-object p1, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;->BYTE_RTC_FRAME:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->frameType:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    return-void
.end method

.method public constructor <init>(Lorg/webrtc/VideoFrame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->videoFrame:Ljava/lang/Object;

    sget-object p1, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;->WEB_RTC_FRAME:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->frameType:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    return-void
.end method


# virtual methods
.method public getVideoFrame()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->videoFrame:Ljava/lang/Object;

    return-object v0
.end method

.method public isByteRTCVideoFrame()Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->frameType:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    sget-object v1, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;->BYTE_RTC_FRAME:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isWebRTCVideoFrame()Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;->frameType:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    sget-object v1, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;->WEB_RTC_FRAME:Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper$Type;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
