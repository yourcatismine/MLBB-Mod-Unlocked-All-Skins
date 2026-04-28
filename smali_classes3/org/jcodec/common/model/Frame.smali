.class public Lorg/jcodec/common/model/Frame;
.super Ljava/lang/Object;
.source "Frame.java"


# instance fields
.field private duration:Lorg/jcodec/common/model/RationalLarge;

.field private frameNo:I

.field private messages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pic:Lorg/jcodec/common/model/Picture;

.field private pixelAspect:Lorg/jcodec/common/model/Rational;

.field private pts:Lorg/jcodec/common/model/RationalLarge;

.field private tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/RationalLarge;Lorg/jcodec/common/model/RationalLarge;Lorg/jcodec/common/model/Rational;ILorg/jcodec/common/model/TapeTimecode;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/model/Picture;",
            "Lorg/jcodec/common/model/RationalLarge;",
            "Lorg/jcodec/common/model/RationalLarge;",
            "Lorg/jcodec/common/model/Rational;",
            "I",
            "Lorg/jcodec/common/model/TapeTimecode;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/model/Frame;->pic:Lorg/jcodec/common/model/Picture;

    iput-object p2, p0, Lorg/jcodec/common/model/Frame;->pts:Lorg/jcodec/common/model/RationalLarge;

    iput-object p3, p0, Lorg/jcodec/common/model/Frame;->duration:Lorg/jcodec/common/model/RationalLarge;

    iput-object p4, p0, Lorg/jcodec/common/model/Frame;->pixelAspect:Lorg/jcodec/common/model/Rational;

    iput-object p6, p0, Lorg/jcodec/common/model/Frame;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    iput p5, p0, Lorg/jcodec/common/model/Frame;->frameNo:I

    iput-object p7, p0, Lorg/jcodec/common/model/Frame;->messages:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getDuration()Lorg/jcodec/common/model/RationalLarge;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->duration:Lorg/jcodec/common/model/RationalLarge;

    return-object v0
.end method

.method public getFrameNo()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Frame;->frameNo:I

    return v0
.end method

.method public getMessages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->messages:Ljava/util/List;

    return-object v0
.end method

.method public getPic()Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->pic:Lorg/jcodec/common/model/Picture;

    return-object v0
.end method

.method public getPixelAspect()Lorg/jcodec/common/model/Rational;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->pixelAspect:Lorg/jcodec/common/model/Rational;

    return-object v0
.end method

.method public getPts()Lorg/jcodec/common/model/RationalLarge;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->pts:Lorg/jcodec/common/model/RationalLarge;

    return-object v0
.end method

.method public getTapeTimecode()Lorg/jcodec/common/model/TapeTimecode;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Frame;->tapeTimecode:Lorg/jcodec/common/model/TapeTimecode;

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
