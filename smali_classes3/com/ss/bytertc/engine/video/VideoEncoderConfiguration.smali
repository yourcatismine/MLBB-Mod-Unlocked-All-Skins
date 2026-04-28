.class public Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;
.super Ljava/lang/Object;
.source "VideoEncoderConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;
    }
.end annotation


# instance fields
.field public dimensions:Lcom/ss/bytertc/engine/video/VideoDimensions;

.field public frameRate:Lcom/ss/bytertc/engine/video/FrameRate;

.field public kBitrate:I

.field public orientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/video/VideoDimensions;Lcom/ss/bytertc/engine/video/FrameRate;ILcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->dimensions:Lcom/ss/bytertc/engine/video/VideoDimensions;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->frameRate:Lcom/ss/bytertc/engine/video/FrameRate;

    iput p3, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->kBitrate:I

    iput-object p4, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->orientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoEncoderConfiguration{dimensions="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->dimensions:Lcom/ss/bytertc/engine/video/VideoDimensions;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", frameRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->frameRate:Lcom/ss/bytertc/engine/video/FrameRate;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bitrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->kBitrate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", orienttationMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;->orientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
