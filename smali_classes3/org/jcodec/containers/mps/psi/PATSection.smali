.class public Lorg/jcodec/containers/mps/psi/PATSection;
.super Lorg/jcodec/containers/mps/psi/PSISection;
.source "PATSection.java"


# instance fields
.field private networkPids:[I

.field private programs:Lorg/jcodec/common/IntIntMap;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/psi/PSISection;[ILorg/jcodec/common/IntIntMap;)V
    .locals 7

    iget v1, p1, Lorg/jcodec/containers/mps/psi/PSISection;->tableId:I

    iget v2, p1, Lorg/jcodec/containers/mps/psi/PSISection;->specificId:I

    iget v3, p1, Lorg/jcodec/containers/mps/psi/PSISection;->versionNumber:I

    iget v4, p1, Lorg/jcodec/containers/mps/psi/PSISection;->currentNextIndicator:I

    iget v5, p1, Lorg/jcodec/containers/mps/psi/PSISection;->sectionNumber:I

    iget v6, p1, Lorg/jcodec/containers/mps/psi/PSISection;->lastSectionNumber:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/containers/mps/psi/PSISection;-><init>(IIIIII)V

    iput-object p2, p0, Lorg/jcodec/containers/mps/psi/PATSection;->networkPids:[I

    iput-object p3, p0, Lorg/jcodec/containers/mps/psi/PATSection;->programs:Lorg/jcodec/common/IntIntMap;

    return-void
.end method

.method public static parsePAT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PATSection;
    .locals 5

    invoke-static {p0}, Lorg/jcodec/containers/mps/psi/PSISection;->parsePSI(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;

    move-result-object v0

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v1

    new-instance v2, Lorg/jcodec/common/IntIntMap;

    invoke-direct {v2}, Lorg/jcodec/common/IntIntMap;-><init>()V

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    const/4 v4, 0x4

    if-le v3, v4, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/lit16 v4, v4, 0x1fff

    if-nez v3, :cond_0

    invoke-virtual {v1, v4}, Lorg/jcodec/common/IntArrayList;->add(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v3, v4}, Lorg/jcodec/common/IntIntMap;->put(II)V

    goto :goto_0

    :cond_1
    new-instance p0, Lorg/jcodec/containers/mps/psi/PATSection;

    invoke-virtual {v1}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lorg/jcodec/containers/mps/psi/PATSection;-><init>(Lorg/jcodec/containers/mps/psi/PSISection;[ILorg/jcodec/common/IntIntMap;)V

    return-object p0
.end method


# virtual methods
.method public getNetworkPids()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PATSection;->networkPids:[I

    return-object v0
.end method

.method public getPrograms()Lorg/jcodec/common/IntIntMap;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PATSection;->programs:Lorg/jcodec/common/IntIntMap;

    return-object v0
.end method
