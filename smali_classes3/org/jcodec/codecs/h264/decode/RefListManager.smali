.class public Lorg/jcodec/codecs/h264/decode/RefListManager;
.super Ljava/lang/Object;
.source "RefListManager.java"


# instance fields
.field private frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

.field private lRefs:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field

.field private numRef:[I

.field private sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

.field private sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/IntObjectMap;Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/codecs/h264/io/model/SliceHeader;",
            "[",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    iget-boolean p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveOverrideFlag:Z

    const/4 p3, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    new-array p2, p3, [I

    iget-object p3, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget p3, p3, v0

    add-int/2addr p3, v1

    aput p3, p2, v0

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget p1, p1, v1

    add-int/2addr p1, v1

    aput p1, p2, v1

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    goto :goto_0

    :cond_0
    new-array p2, p3, [I

    iget-object p3, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p3, p3, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->numRefIdxActiveMinus1:[I

    aget p3, p3, v0

    add-int/2addr p3, v1

    aput p3, p2, v0

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->numRefIdxActiveMinus1:[I

    aget p1, p1, v1

    add-int/2addr p1, v1

    aput p1, p2, v1

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    :goto_0
    iput-object p4, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    return-void
.end method

.method private buildList(Ljava/util/Comparator;Ljava/util/Comparator;)[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;",
            "Ljava/util/Comparator<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;)[",
            "Lorg/jcodec/codecs/h264/io/model/Frame;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    array-length v0, v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    invoke-virtual {v1}, Lorg/jcodec/common/IntObjectMap;->size()I

    move-result v1

    add-int/2addr v0, v1

    new-array v0, v0, [Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, p1, v1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->copySort(Ljava/util/Comparator;Lorg/jcodec/codecs/h264/io/model/Frame;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, p2, v1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->copySort(Ljava/util/Comparator;Lorg/jcodec/codecs/h264/io/model/Frame;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p2

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->count([Lorg/jcodec/codecs/h264/io/model/Frame;)I

    move-result v1

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/h264/decode/RefListManager;->count([Lorg/jcodec/codecs/h264/io/model/Frame;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v6, p1, v4

    aput-object v6, v0, v5

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v2, :cond_1

    aget-object v1, p2, p1

    aput-object v1, v0, v5

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    invoke-virtual {p1}, Lorg/jcodec/common/IntObjectMap;->keys()[I

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->sort([I)V

    :goto_2
    array-length p2, p1

    if-ge v3, p2, :cond_2

    iget-object p2, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    aget v1, p1, v3

    invoke-virtual {p2, v1}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/codecs/h264/io/model/Frame;

    aput-object p2, v0, v5

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method private buildRefListB()[[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 6

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/Frame;->POCDesc:Ljava/util/Comparator;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/Frame;->POCAsc:Ljava/util/Comparator;

    invoke-direct {p0, v0, v1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->buildList(Ljava/util/Comparator;Ljava/util/Comparator;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/Frame;->POCAsc:Ljava/util/Comparator;

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/Frame;->POCDesc:Ljava/util/Comparator;

    invoke-direct {p0, v1, v2}, Lorg/jcodec/codecs/h264/decode/RefListManager;->buildList(Ljava/util/Comparator;Ljava/util/Comparator;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->arrayEqualsObj([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    invoke-direct {p0, v1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->count([Lorg/jcodec/codecs/h264/io/model/Frame;)I

    move-result v2

    if-le v2, v4, :cond_0

    aget-object v2, v1, v4

    aget-object v5, v1, v3

    aput-object v5, v1, v4

    aput-object v2, v1, v3

    :cond_0
    const/4 v2, 0x2

    new-array v2, v2, [[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v5, v5, v3

    invoke-static {v0, v5}, Lorg/jcodec/platform/Platform;->copyOfObj([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/h264/io/model/Frame;

    aput-object v0, v2, v3

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v0, v0, v4

    invoke-static {v1, v0}, Lorg/jcodec/platform/Platform;->copyOfObj([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/h264/io/model/Frame;

    aput-object v0, v2, v4

    aget-object v0, v2, v3

    invoke-direct {p0, v0, v3}, Lorg/jcodec/codecs/h264/decode/RefListManager;->reorder([Lorg/jcodec/common/model/Picture;I)V

    aget-object v0, v2, v4

    invoke-direct {p0, v0, v4}, Lorg/jcodec/codecs/h264/decode/RefListManager;->reorder([Lorg/jcodec/common/model/Picture;I)V

    return-object v2
.end method

.method private buildRefListP()[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 9

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    shl-int v1, v2, v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    new-array v2, v2, [Lorg/jcodec/codecs/h264/io/model/Frame;

    add-int/lit8 v4, v0, -0x1

    const/4 v5, 0x0

    :goto_0
    sub-int v6, v0, v1

    if-lt v4, v6, :cond_3

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v6, v6, v3

    if-ge v5, v6, :cond_3

    if-gez v4, :cond_0

    add-int v6, v4, v1

    goto :goto_1

    :cond_0
    move v6, v4

    :goto_1
    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    aget-object v7, v7, v6

    if-eqz v7, :cond_2

    sget-object v8, Lorg/jcodec/codecs/h264/H264Const;->NO_PIC:Lorg/jcodec/common/model/Picture;

    if-ne v7, v8, :cond_1

    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    aget-object v6, v7, v6

    :goto_2
    aput-object v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    :cond_2
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    invoke-virtual {v0}, Lorg/jcodec/common/IntObjectMap;->keys()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    const/4 v1, 0x0

    :goto_3
    array-length v4, v0

    if-ge v1, v4, :cond_4

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v4, v4, v3

    if-ge v5, v4, :cond_4

    add-int/lit8 v4, v5, 0x1

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->lRefs:Lorg/jcodec/common/IntObjectMap;

    aget v7, v0, v1

    invoke-virtual {v6, v7}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/codecs/h264/io/model/Frame;

    aput-object v6, v2, v5

    add-int/lit8 v1, v1, 0x1

    move v5, v4

    goto :goto_3

    :cond_4
    invoke-direct {p0, v2, v3}, Lorg/jcodec/codecs/h264/decode/RefListManager;->reorder([Lorg/jcodec/common/model/Picture;I)V

    return-object v2
.end method

.method private copySort(Ljava/util/Comparator;Lorg/jcodec/codecs/h264/io/model/Frame;)[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ")[",
            "Lorg/jcodec/codecs/h264/io/model/Frame;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    array-length v1, v0

    invoke-static {v0, v1}, Lorg/jcodec/platform/Platform;->copyOfObj([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/h264/io/model/Frame;

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    invoke-interface {p1, p2, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v0, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private count([Lorg/jcodec/codecs/h264/io/model/Frame;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    aget-object v1, p1, v0

    if-nez v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    array-length p1, p1

    return p1
.end method

.method private reorder([Lorg/jcodec/common/model/Picture;I)V
    .locals 9

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v0, v0, p2

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    shl-int v1, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_1
    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v5, v5, p2

    aget-object v5, v5, v3

    array-length v5, v5

    if-ge v4, v5, :cond_7

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v5, v5, p2

    aget-object v5, v5, v3

    aget v5, v5, v4

    if-eqz v5, :cond_4

    if-eq v5, v2, :cond_3

    const/4 v6, 0x2

    if-eq v5, v6, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "long term"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v5, v5, p2

    aget-object v5, v5, v2

    aget v5, v5, v4

    add-int/2addr v0, v5

    add-int/2addr v0, v2

    invoke-static {v0, v1}, Lorg/jcodec/common/tools/MathUtil;->wrap(II)I

    move-result v0

    goto :goto_0

    :cond_4
    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v5, v5, p2

    aget-object v5, v5, v2

    aget v5, v5, v4

    sub-int/2addr v0, v5

    sub-int/2addr v0, v2

    invoke-static {v0, v1}, Lorg/jcodec/common/tools/MathUtil;->wrap(II)I

    move-result v0

    :goto_0
    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v5, v5, p2

    sub-int/2addr v5, v2

    :goto_1
    if-le v5, v4, :cond_5

    add-int/lit8 v6, v5, -0x1

    aget-object v6, p1, v6

    aput-object v6, p1, v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    :cond_5
    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    aget-object v5, v5, v0

    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    move v5, v4

    move v6, v5

    :goto_2
    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->numRef:[I

    aget v7, v7, p2

    if-ge v5, v7, :cond_1

    aget-object v7, p1, v5

    if-eqz v7, :cond_1

    iget-object v8, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    aget-object v8, v8, v0

    if-eq v7, v8, :cond_6

    add-int/lit8 v8, v6, 0x1

    aput-object v7, p1, v6

    move v6, v8

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_7
    return-void
.end method


# virtual methods
.method public getRefList()[[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 9

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v1, v2, :cond_0

    new-array v1, v3, [[Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0}, Lorg/jcodec/codecs/h264/decode/RefListManager;->buildRefListP()[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v0, v1, v4

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/RefListManager;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v1, v2, :cond_1

    invoke-direct {p0}, Lorg/jcodec/codecs/h264/decode/RefListManager;->buildRefListB()[[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    :cond_1
    :goto_0
    new-array v1, v4, [Ljava/lang/Object;

    const-string v2, "------"

    aput-object v2, v1, v5

    invoke-static {v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v3, :cond_4

    aget-object v2, v0, v1

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    :goto_2
    aget-object v6, v0, v1

    array-length v7, v6

    if-ge v2, v7, :cond_3

    aget-object v6, v6, v2

    if-eqz v6, :cond_2

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "REF[%d][%d]: "

    aput-object v7, v6, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    aget-object v7, v0, v1

    aget-object v7, v7, v2

    invoke-virtual {v7}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x3

    aput-object v7, v6, v8

    invoke-static {v6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-object v0
.end method
