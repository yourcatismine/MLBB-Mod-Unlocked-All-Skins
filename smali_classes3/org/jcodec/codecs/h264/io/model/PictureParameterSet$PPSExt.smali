.class public Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;
.super Ljava/lang/Object;
.source "PictureParameterSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PPSExt"
.end annotation


# instance fields
.field public scalingMatrix:[[I

.field public secondChromaQpIndexOffset:I

.field public transform8x8ModeFlag:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getScalingMatrix()[[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;->scalingMatrix:[[I

    return-object v0
.end method

.method public getSecondChromaQpIndexOffset()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;->secondChromaQpIndexOffset:I

    return v0
.end method

.method public isTransform8x8ModeFlag()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;->transform8x8ModeFlag:Z

    return v0
.end method
