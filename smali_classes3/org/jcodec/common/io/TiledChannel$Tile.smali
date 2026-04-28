.class Lorg/jcodec/common/io/TiledChannel$Tile;
.super Ljava/lang/Object;
.source "TiledChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/io/TiledChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Tile"
.end annotation


# instance fields
.field private data:[B

.field final synthetic this$0:Lorg/jcodec/common/io/TiledChannel;

.field private tileLength:I

.field private tileStart:J


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/TiledChannel;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->this$0:Lorg/jcodec/common/io/TiledChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, 0x80000

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->data:[B

    return-void
.end method

.method static synthetic access$100(Lorg/jcodec/common/io/TiledChannel$Tile;)J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    return-wide v0
.end method


# virtual methods
.method public eof()Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public fetch(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->data:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    invoke-interface {p1, v0}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    if-ne v1, v3, :cond_0

    :cond_1
    iget-wide v4, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    iget p1, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    int-to-long v6, p1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    iget-object p1, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->data:[B

    array-length p1, p1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    sub-int/2addr p1, v0

    if-nez p1, :cond_2

    if-ne v1, v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, p1

    :goto_0
    iput v3, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Tile "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    iget v2, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TiledChannel"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public in(J)Z
    .locals 4

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    iget v2, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public readTo(Ljava/nio/ByteBuffer;)I
    .locals 4

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->this$0:Lorg/jcodec/common/io/TiledChannel;

    invoke-static {v0}, Lorg/jcodec/common/io/TiledChannel;->access$000(Lorg/jcodec/common/io/TiledChannel;)J

    move-result-wide v0

    iget-wide v2, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iget v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->data:[B

    invoke-virtual {p1, v0, v1, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    :cond_0
    return v2
.end method

.method public reset(J)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileLength:I

    iput-wide p1, p0, Lorg/jcodec/common/io/TiledChannel$Tile;->tileStart:J

    return-void
.end method
