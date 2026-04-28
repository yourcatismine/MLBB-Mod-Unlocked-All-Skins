.class public Lorg/jcodec/containers/mps/psi/PSISection;
.super Ljava/lang/Object;
.source "PSISection.java"


# instance fields
.field protected currentNextIndicator:I

.field protected lastSectionNumber:I

.field protected sectionNumber:I

.field protected specificId:I

.field protected tableId:I

.field protected versionNumber:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/containers/mps/psi/PSISection;->tableId:I

    iput p2, p0, Lorg/jcodec/containers/mps/psi/PSISection;->specificId:I

    iput p3, p0, Lorg/jcodec/containers/mps/psi/PSISection;->versionNumber:I

    iput p4, p0, Lorg/jcodec/containers/mps/psi/PSISection;->currentNextIndicator:I

    iput p5, p0, Lorg/jcodec/containers/mps/psi/PSISection;->sectionNumber:I

    iput p6, p0, Lorg/jcodec/containers/mps/psi/PSISection;->lastSectionNumber:I

    return-void
.end method

.method public static parsePSI(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;
    .locals 8

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v2, v0, 0xff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    const v3, 0xc000

    and-int/2addr v3, v0

    const v4, 0x8000

    if-ne v3, v4, :cond_0

    and-int/lit16 v0, v0, 0xfff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int v3, v0, v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, v0, 0x1

    and-int/lit8 v4, v1, 0x1f

    and-int/lit8 v5, v0, 0x1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v6, v0, 0xff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 v7, p0, 0xff

    new-instance p0, Lorg/jcodec/containers/mps/psi/PSISection;

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/containers/mps/psi/PSISection;-><init>(IIIIII)V

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Invalid section data"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getCurrentNextIndicator()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->currentNextIndicator:I

    return v0
.end method

.method public getLastSectionNumber()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->lastSectionNumber:I

    return v0
.end method

.method public getSectionNumber()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->sectionNumber:I

    return v0
.end method

.method public getSpecificId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->specificId:I

    return v0
.end method

.method public getTableId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->tableId:I

    return v0
.end method

.method public getVersionNumber()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PSISection;->versionNumber:I

    return v0
.end method
