.class public Lcom/ss/bytertc/engine/VideoEncoderConfig;
.super Ljava/lang/Object;
.source "VideoEncoderConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;,
        Lcom/ss/bytertc/engine/VideoEncoderConfig$VideoCodecType;,
        Lcom/ss/bytertc/engine/VideoEncoderConfig$CodecMode;,
        Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;
    }
.end annotation


# instance fields
.field public encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

.field public frameRate:I

.field public height:I

.field public maxBitrate:I

.field public scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    return-void
.end method

.method public constructor <init>(IIIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    iput p1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->height:I

    iput p3, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->frameRate:I

    iput p4, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->maxBitrate:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    return-void
.end method

.method public constructor <init>(IIIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p6, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    iput-object p6, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    sget-object p6, Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    iput-object p6, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    iput p1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->height:I

    iput p3, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->frameRate:I

    iput p4, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->maxBitrate:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    invoke-static {p8}, Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    return-void
.end method

.method private static create(IIIII)Lcom/ss/bytertc/engine/VideoStreamDescription;
    .locals 7

    new-instance v6, Lcom/ss/bytertc/engine/VideoStreamDescription;

    move-object v0, v6

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ss/bytertc/engine/VideoStreamDescription;-><init>(IIIII)V

    return-object v6
.end method


# virtual methods
.method public isValid()Z
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->width:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->height:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->frameRate:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoEncoderConfig{width="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", frameRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->frameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxBitrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->maxBitrate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", scaleMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", encodePreference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
