.class final Lorg/jcodec/movtool/SetPAR$1;
.super Ljava/lang/Object;
.source "SetPAR.java"

# interfaces
.implements Lorg/jcodec/movtool/MP4Edit;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/movtool/SetPAR;->main1([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$newPAR:Lorg/jcodec/common/model/Rational;


# direct methods
.method constructor <init>(Lorg/jcodec/common/model/Rational;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/movtool/SetPAR$1;->val$newPAR:Lorg/jcodec/common/model/Rational;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 5

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getVideoTrack()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/movtool/SetPAR$1;->val$newPAR:Lorg/jcodec/common/model/Rational;

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setPAR(Lorg/jcodec/common/model/Rational;)V

    const-class v0, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    const-string v1, "mdia.minf.stbl.stsd"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->getBoxes()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/Box;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    if-eqz v1, :cond_0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;->getHeight()I

    move-result v0

    iget-object v2, p0, Lorg/jcodec/movtool/SetPAR$1;->val$newPAR:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v2

    mul-int v2, v2, v1

    iget-object v3, p0, Lorg/jcodec/movtool/SetPAR$1;->val$newPAR:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v3}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v3

    div-int/2addr v2, v3

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTrackHeader()Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    move-result-object v3

    int-to-float v4, v2

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->setWidth(F)V

    const-string/jumbo v3, "tapt"

    invoke-static {p1, v3}, Lorg/jcodec/containers/mp4/BoxUtil;->containsBox(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Lorg/jcodec/common/model/Size;

    invoke-direct {v3, v1, v0}, Lorg/jcodec/common/model/Size;-><init>(II)V

    new-instance v1, Lorg/jcodec/common/model/Size;

    invoke-direct {v1, v2, v0}, Lorg/jcodec/common/model/Size;-><init>(II)V

    invoke-virtual {p1, v3, v1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setAperture(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V

    :cond_0
    return-void
.end method

.method public applyToFragment(Lorg/jcodec/containers/mp4/boxes/MovieBox;[Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;)V
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
