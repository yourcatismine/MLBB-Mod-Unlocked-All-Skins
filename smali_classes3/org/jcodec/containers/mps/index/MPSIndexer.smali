.class public Lorg/jcodec/containers/mps/index/MPSIndexer;
.super Lorg/jcodec/containers/mps/index/BaseIndexer;
.source "MPSIndexer.java"


# instance fields
.field private predFileStart:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer;-><init>()V

    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mps/index/MPSIndexer;

    invoke-direct {v0}, Lorg/jcodec/containers/mps/index/MPSIndexer;-><init>()V

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lorg/jcodec/containers/mps/index/MPSIndexer$2;

    invoke-direct {v2}, Lorg/jcodec/containers/mps/index/MPSIndexer$2;-><init>()V

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/containers/mps/index/MPSIndexer;->index(Ljava/io/File;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    const/high16 v1, 0x10000

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MPSIndexer;->serialize()Lorg/jcodec/containers/mps/index/MPSIndex;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mps/index/MPSIndex;->serializeTo(Ljava/nio/ByteBuffer;)V

    new-instance v0, Ljava/io/File;

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lorg/jcodec/common/io/NIOUtils;->writeTo(Ljava/nio/ByteBuffer;Ljava/io/File;)V

    return-void
.end method

.method private newReader()Lorg/jcodec/common/io/NIOUtils$FileReader;
    .locals 1

    new-instance v0, Lorg/jcodec/containers/mps/index/MPSIndexer$1;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mps/index/MPSIndexer$1;-><init>(Lorg/jcodec/containers/mps/index/MPSIndexer;)V

    return-object v0
.end method


# virtual methods
.method public index(Ljava/io/File;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/MPSIndexer;->newReader()Lorg/jcodec/common/io/NIOUtils$FileReader;

    move-result-object v0

    const/high16 v1, 0x10000

    invoke-virtual {v0, p1, v1, p2}, Lorg/jcodec/common/io/NIOUtils$FileReader;->readFile(Ljava/io/File;ILorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    return-void
.end method

.method public indexChannel(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/MPSIndexer;->newReader()Lorg/jcodec/common/io/NIOUtils$FileReader;

    move-result-object v0

    const/high16 v1, 0x10000

    invoke-virtual {v0, p1, v1, p2}, Lorg/jcodec/common/io/NIOUtils$FileReader;->readChannel(Lorg/jcodec/common/io/SeekableByteChannel;ILorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    return-void
.end method

.method protected pes(Ljava/nio/ByteBuffer;JII)V
    .locals 10

    invoke-static {p5}, Lorg/jcodec/containers/mps/MPSUtils;->mediaStream(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2, p3}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v0

    iget-wide v1, p0, Lorg/jcodec/containers/mps/index/MPSIndexer;->predFileStart:J

    const/4 v3, 0x0

    cmp-long v4, v1, p2

    if-eqz v4, :cond_1

    sub-long v1, p2, v1

    long-to-int v2, v1

    add-int/2addr v3, v2

    :cond_1
    int-to-long v6, p4

    add-long/2addr p2, v6

    iput-wide p2, p0, Lorg/jcodec/containers/mps/index/MPSIndexer;->predFileStart:J

    int-to-long v4, v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    int-to-long v8, p2

    invoke-static/range {v4 .. v9}, Lorg/jcodec/containers/mps/index/MPSIndex;->makePESToken(JJJ)J

    move-result-wide p2

    invoke-virtual {p0, p5, p2, p3}, Lorg/jcodec/containers/mps/index/MPSIndexer;->savePESMeta(IJ)V

    invoke-virtual {p0, p5}, Lorg/jcodec/containers/mps/index/MPSIndexer;->getAnalyser(I)Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->pkt(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mps/PESPacket;)V

    return-void
.end method
