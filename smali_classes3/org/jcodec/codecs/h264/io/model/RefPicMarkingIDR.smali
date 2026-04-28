.class public Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;
.super Ljava/lang/Object;
.source "RefPicMarkingIDR.java"


# instance fields
.field discardDecodedPics:Z

.field useForlongTerm:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->discardDecodedPics:Z

    iput-boolean p2, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->useForlongTerm:Z

    return-void
.end method


# virtual methods
.method public isDiscardDecodedPics()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->discardDecodedPics:Z

    return v0
.end method

.method public isUseForlongTerm()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->useForlongTerm:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
