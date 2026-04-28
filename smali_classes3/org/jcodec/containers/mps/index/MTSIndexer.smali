.class public Lorg/jcodec/containers/mps/index/MTSIndexer;
.super Ljava/lang/Object;
.source "MTSIndexer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;,
        Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;
    }
.end annotation


# static fields
.field public static final BUFFER_SIZE:I = 0x17800


# instance fields
.field private indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mps/index/MTSIndexer;)[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    return-object p0
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-direct {v1}, Lorg/jcodec/containers/mps/index/MTSIndexer;-><init>()V

    new-instance v2, Lorg/jcodec/containers/mps/index/MTSIndexer$1;

    invoke-direct {v2}, Lorg/jcodec/containers/mps/index/MTSIndexer$1;-><init>()V

    invoke-virtual {v1, v0, v2}, Lorg/jcodec/containers/mps/index/MTSIndexer;->index(Ljava/io/File;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    invoke-virtual {v1}, Lorg/jcodec/containers/mps/index/MTSIndexer;->serialize()Lorg/jcodec/containers/mps/index/MTSIndex;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MTSIndex;->serialize()Ljava/nio/ByteBuffer;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->writeTo(Ljava/nio/ByteBuffer;Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public index(Ljava/io/File;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/containers/mps/MTSUtils;->getMediaPids(Ljava/io/File;)[I

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexReader(Lorg/jcodec/common/io/NIOUtils$FileReaderListener;[I)Lorg/jcodec/common/io/NIOUtils$FileReader;

    move-result-object v0

    const v1, 0x17800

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

    invoke-static {p1}, Lorg/jcodec/containers/mps/MTSUtils;->getMediaPidsFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)[I

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexReader(Lorg/jcodec/common/io/NIOUtils$FileReaderListener;[I)Lorg/jcodec/common/io/NIOUtils$FileReader;

    move-result-object v0

    const v1, 0x17800

    invoke-virtual {v0, p1, v1, p2}, Lorg/jcodec/common/io/NIOUtils$FileReader;->readChannel(Lorg/jcodec/common/io/SeekableByteChannel;ILorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    return-void
.end method

.method public indexReader(Lorg/jcodec/common/io/NIOUtils$FileReaderListener;[I)Lorg/jcodec/common/io/NIOUtils$FileReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length p1, p2

    new-array p1, p1, [Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    const/4 p1, 0x0

    :goto_0
    array-length v0, p2

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    new-instance v1, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    aget v2, p2, p1

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;-><init>(I)V

    aput-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;

    invoke-direct {p1, p0}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSFileReader;-><init>(Lorg/jcodec/containers/mps/index/MTSIndexer;)V

    return-object p1
.end method

.method public serialize()Lorg/jcodec/containers/mps/index/MTSIndex;
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    array-length v0, v0

    new-array v0, v0, [Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MTSIndexer;->indexers:[Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->serializeTo()Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/jcodec/containers/mps/index/MTSIndex;

    invoke-direct {v1, v0}, Lorg/jcodec/containers/mps/index/MTSIndex;-><init>([Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;)V

    return-object v1
.end method
