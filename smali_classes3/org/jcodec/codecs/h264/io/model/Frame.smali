.class public Lorg/jcodec/codecs/h264/io/model/Frame;
.super Lorg/jcodec/common/model/Picture;
.source "Frame.java"


# static fields
.field public static POCAsc:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field

.field public static POCDesc:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private frameNo:I

.field private frameType:Lorg/jcodec/codecs/h264/io/model/SliceType;

.field private mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

.field private poc:I

.field private refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

.field private shortTerm:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/h264/io/model/Frame$1;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/io/model/Frame$1;-><init>()V

    sput-object v0, Lorg/jcodec/codecs/h264/io/model/Frame;->POCAsc:Ljava/util/Comparator;

    new-instance v0, Lorg/jcodec/codecs/h264/io/model/Frame$2;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/io/model/Frame$2;-><init>()V

    sput-object v0, Lorg/jcodec/codecs/h264/io/model/Frame;->POCDesc:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(II[[BLorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;ILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V
    .locals 9

    move-object v8, p0

    const/4 v4, 0x0

    move-object v0, v4

    check-cast v0, [[B

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    move v0, p6

    iput v0, v8, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    move-object/from16 v0, p8

    iput-object v0, v8, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-object/from16 v0, p9

    iput-object v0, v8, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    move/from16 v0, p10

    iput v0, v8, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    const/4 v0, 0x1

    iput-boolean v0, v8, Lorg/jcodec/codecs/h264/io/model/Frame;->shortTerm:Z

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/codecs/h264/io/model/Frame;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    return p0
.end method

.method public static createFrame(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 13

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->createCompatible()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    new-instance v12, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v4

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v5

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v6

    iget v7, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    iget-object v8, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    iget-object v9, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    iget-object v10, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget v11, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    move-object v1, v12

    invoke-direct/range {v1 .. v11}, Lorg/jcodec/codecs/h264/io/model/Frame;-><init>(II[[BLorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;ILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    return-object v12
.end method


# virtual methods
.method public cloneCropped()Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->cropNeeded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->cropped()Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->createFrame(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->copyFrom(Lorg/jcodec/common/model/Picture;)V

    return-object v0
.end method

.method public bridge synthetic cloneCropped()Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->cloneCropped()Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    return-object v0
.end method

.method public copyFromFrame(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 1

    invoke-super {p0, p1}, Lorg/jcodec/common/model/Picture;->copyFrom(Lorg/jcodec/common/model/Picture;)V

    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    iput v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    iput-object v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/io/model/Frame;->shortTerm:Z

    iput-boolean v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->shortTerm:Z

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    iput-object v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    iput p1, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    return-void
.end method

.method public cropped()Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 13

    invoke-super {p0}, Lorg/jcodec/common/model/Picture;->cropped()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    new-instance v12, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v4

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v5

    const/4 v6, 0x0

    iget v7, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    iget-object v8, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    iget-object v9, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    iget-object v10, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget v11, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    move-object v1, v12

    invoke-direct/range {v1 .. v11}, Lorg/jcodec/codecs/h264/io/model/Frame;-><init>(II[[BLorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;ILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    return-object v12
.end method

.method public bridge synthetic cropped()Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/Frame;->cropped()Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    return-object v0
.end method

.method public getFrameNo()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameNo:I

    return v0
.end method

.method public getFrameType()Lorg/jcodec/codecs/h264/io/model/SliceType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->frameType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    return-object v0
.end method

.method public getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    return-object v0
.end method

.method public getPOC()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->poc:I

    return v0
.end method

.method public getRefsUsed()[[[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    return-object v0
.end method

.method public isShortTerm()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->shortTerm:Z

    return v0
.end method

.method public setShortTerm(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/jcodec/codecs/h264/io/model/Frame;->shortTerm:Z

    return-void
.end method
