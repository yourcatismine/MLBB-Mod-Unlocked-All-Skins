.class final Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;
.super Lorg/jcodec/common/io/NIOUtils$FileReader;
.source "MTSIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/MTSIndexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MTSFileReader"
.end annotation


# instance fields
.field private indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/index/MTSIndexer;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/io/NIOUtils$FileReader;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;

    return-void
.end method


# virtual methods
.method protected analyseBuffer(Ljava/nio/ByteBuffer;J)V
    .locals 6

    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0xbc

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide/16 v1, 0xbc

    add-long/2addr p2, v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x47

    invoke-static {v2, v1}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v1, v2

    and-int/lit16 v1, v1, 0x1fff

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-static {v3}, Lorg/jcodec/containers/mps/index/MTSIndexer;->access$000(Lorg/jcodec/containers/mps/index/MTSIndexer;)[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-static {v3}, Lorg/jcodec/containers/mps/index/MTSIndexer;->access$000(Lorg/jcodec/containers/mps/index/MTSIndexer;)[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-static {v3}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->access$100(Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;)I

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {v0, v3}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_1
    iget-object v3, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-static {v3}, Lorg/jcodec/containers/mps/index/MTSIndexer;->access$000(Lorg/jcodec/containers/mps/index/MTSIndexer;)[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    int-to-long v4, v4

    sub-long v4, p2, v4

    invoke-virtual {v3, v0, v4, v5}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->analyseBuffer(Ljava/nio/ByteBuffer;J)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected data(Ljava/nio/ByteBuffer;J)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->analyseBuffer(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method protected done()V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;->indexer:Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MTSIndexer;->access$000(Lorg/jcodec/containers/mps/index/MTSIndexer;)[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->finishAnalyse()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
