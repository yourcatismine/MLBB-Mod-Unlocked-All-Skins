.class public Lorg/jcodec/containers/mps/psi/PMTSection;
.super Lorg/jcodec/containers/mps/psi/PSISection;
.source "PMTSection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;,
        Lorg/jcodec/containers/mps/psi/PMTSection$Tag;
    }
.end annotation


# instance fields
.field private pcrPid:I

.field private streams:[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

.field private tags:[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/psi/PSISection;I[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;)V
    .locals 7

    iget v1, p1, Lorg/jcodec/containers/mps/psi/PSISection;->tableId:I

    iget v2, p1, Lorg/jcodec/containers/mps/psi/PSISection;->specificId:I

    iget v3, p1, Lorg/jcodec/containers/mps/psi/PSISection;->versionNumber:I

    iget v4, p1, Lorg/jcodec/containers/mps/psi/PSISection;->currentNextIndicator:I

    iget v5, p1, Lorg/jcodec/containers/mps/psi/PSISection;->sectionNumber:I

    iget v6, p1, Lorg/jcodec/containers/mps/psi/PSISection;->lastSectionNumber:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/containers/mps/psi/PSISection;-><init>(IIIIII)V

    iput p2, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->pcrPid:I

    iput-object p3, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->tags:[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;

    iput-object p4, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->streams:[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    return-void
.end method

.method public static parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;
    .locals 9

    invoke-static {p0}, Lorg/jcodec/containers/mps/psi/PSISection;->parsePSI(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;

    move-result-object v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    and-int/lit16 v1, v1, 0x1fff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    and-int/2addr v3, v2

    and-int/lit16 v3, v3, 0xfff

    invoke-static {p0, v3}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mps/psi/PMTSection;->parseTags(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    const/4 v6, 0x4

    if-le v5, v6, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v2

    and-int/lit16 v6, v6, 0x1fff

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v7

    and-int/2addr v7, v2

    and-int/lit16 v7, v7, 0xfff

    invoke-static {p0, v7}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v7

    new-instance v8, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    invoke-static {v7}, Lorg/jcodec/containers/mps/MPSUtils;->parseDescriptors(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v8, v5, v6, v7}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;-><init>(IILjava/util/List;)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/containers/mps/psi/PMTSection;

    const/4 v2, 0x0

    new-array v5, v2, [Lorg/jcodec/containers/mps/psi/PMTSection$Tag;

    invoke-interface {v3, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/jcodec/containers/mps/psi/PMTSection$Tag;

    new-array v2, v2, [Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    invoke-interface {v4, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    invoke-direct {p0, v0, v1, v3, v2}, Lorg/jcodec/containers/mps/psi/PMTSection;-><init>(Lorg/jcodec/containers/mps/psi/PSISection;I[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;)V

    return-object p0
.end method

.method static parseTags(Ljava/nio/ByteBuffer;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/psi/PMTSection$Tag;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    new-instance v3, Lorg/jcodec/containers/mps/psi/PMTSection$Tag;

    invoke-static {p0, v2}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lorg/jcodec/containers/mps/psi/PMTSection$Tag;-><init>(ILjava/nio/ByteBuffer;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getPcrPid()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->pcrPid:I

    return v0
.end method

.method public getStreams()[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->streams:[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    return-object v0
.end method

.method public getTags()[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection;->tags:[Lorg/jcodec/containers/mps/psi/PMTSection$Tag;

    return-object v0
.end method
