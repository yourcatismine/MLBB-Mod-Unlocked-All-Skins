.class public Lorg/webrtc/VideoEncoder$Settings;
.super Ljava/lang/Object;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation


# instance fields
.field public final bitrateMode:Lorg/webrtc/VideoEncoder$BitrateMode;

.field public final height:I

.field public final matrixId:I

.field public final maxQp:I

.field public final minQp:I

.field public final primaryId:I

.field public final rangeId:I

.field public final scaleMode:Lorg/webrtc/VideoEncoder$ScaleMode;

.field public final targetBps:I

.field public final targetFps:I

.field public final temporalLayerNum:I

.field public final transferId:I

.field public final width:I


# direct methods
.method public constructor <init>(IIIIIIIIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/webrtc/VideoEncoder$Settings;->width:I

    iput p2, p0, Lorg/webrtc/VideoEncoder$Settings;->height:I

    invoke-static {p3}, Lorg/webrtc/VideoEncoder$ScaleMode;->fromValue(I)Lorg/webrtc/VideoEncoder$ScaleMode;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/VideoEncoder$Settings;->scaleMode:Lorg/webrtc/VideoEncoder$ScaleMode;

    iput p4, p0, Lorg/webrtc/VideoEncoder$Settings;->targetBps:I

    iput p5, p0, Lorg/webrtc/VideoEncoder$Settings;->targetFps:I

    iput p6, p0, Lorg/webrtc/VideoEncoder$Settings;->primaryId:I

    iput p7, p0, Lorg/webrtc/VideoEncoder$Settings;->transferId:I

    iput p8, p0, Lorg/webrtc/VideoEncoder$Settings;->matrixId:I

    iput p9, p0, Lorg/webrtc/VideoEncoder$Settings;->rangeId:I

    iput p10, p0, Lorg/webrtc/VideoEncoder$Settings;->maxQp:I

    iput p11, p0, Lorg/webrtc/VideoEncoder$Settings;->minQp:I

    iput p12, p0, Lorg/webrtc/VideoEncoder$Settings;->temporalLayerNum:I

    invoke-static {p13}, Lorg/webrtc/VideoEncoder$BitrateMode;->fromValue(I)Lorg/webrtc/VideoEncoder$BitrateMode;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/VideoEncoder$Settings;->bitrateMode:Lorg/webrtc/VideoEncoder$BitrateMode;

    return-void
.end method
