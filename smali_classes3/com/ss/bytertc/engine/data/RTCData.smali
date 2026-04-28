.class public Lcom/ss/bytertc/engine/data/RTCData;
.super Ljava/lang/Object;
.source "RTCData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/data/RTCData$SingletonHelper;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCData"


# instance fields
.field private mOrientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

.field private videoStreamDescriptions:[Lcom/ss/bytertc/engine/VideoStreamDescription;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/ss/bytertc/engine/VideoStreamDescription;

    iput-object v0, p0, Lcom/ss/bytertc/engine/data/RTCData;->videoStreamDescriptions:[Lcom/ss/bytertc/engine/VideoStreamDescription;

    new-instance v0, Lcom/ss/bytertc/engine/VideoStreamDescription;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/VideoStreamDescription;-><init>()V

    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x280

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x168

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    const/16 v1, 0x14

    iput v1, v0, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    const/16 v1, 0x258

    iput v1, v0, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/RTCData;->videoStreamDescriptions:[Lcom/ss/bytertc/engine/VideoStreamDescription;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->ORIENTATION_MODE_ADAPTIVE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/data/RTCData;->mOrientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-void
.end method

.method public static instance()Lcom/ss/bytertc/engine/data/RTCData;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/data/RTCData$SingletonHelper;->access$000()Lcom/ss/bytertc/engine/data/RTCData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getOrientationMode()Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RTCData;->mOrientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-object v0
.end method

.method public getVideoStreamDescriptions()[Lcom/ss/bytertc/engine/VideoStreamDescription;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RTCData;->videoStreamDescriptions:[Lcom/ss/bytertc/engine/VideoStreamDescription;

    return-object v0
.end method

.method public setOrientationMode(Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RTCData;->mOrientationMode:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-void
.end method

.method public setVideoStreamDescriptions([Lcom/ss/bytertc/engine/VideoStreamDescription;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setVideoStreamDescriptions: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RTCData"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RTCData;->videoStreamDescriptions:[Lcom/ss/bytertc/engine/VideoStreamDescription;

    return-void
.end method
