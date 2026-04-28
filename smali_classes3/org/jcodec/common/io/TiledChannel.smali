.class public Lorg/jcodec/common/io/TiledChannel;
.super Ljava/lang/Object;
.source "TiledChannel.java"

# interfaces
.implements Lorg/jcodec/common/io/SeekableByteChannel;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/common/io/TiledChannel$Tile;
    }
.end annotation


# static fields
.field private static final LOG_TAG_TILED_CHANNEL:Ljava/lang/String; = "TiledChannel"

.field private static final TILE_CAPACITY:I = 0x80000


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private cur:Lorg/jcodec/common/io/TiledChannel$Tile;

.field private pos:J


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance p1, Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-direct {p1, p0}, Lorg/jcodec/common/io/TiledChannel$Tile;-><init>(Lorg/jcodec/common/io/TiledChannel;)V

    iput-object p1, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/common/io/TiledChannel;)J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel;->pos:J

    return-wide v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public isOpen()Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->isOpen()Z

    move-result v0

    return v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lorg/jcodec/common/io/TiledChannel;->pos:J

    return-wide v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {v0}, Lorg/jcodec/common/io/TiledChannel$Tile;->eof()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    :cond_1
    iget-object v2, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {v2, p1}, Lorg/jcodec/common/io/TiledChannel$Tile;->readTo(Ljava/nio/ByteBuffer;)I

    move-result v2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    iget-object v4, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v3, v4}, Lorg/jcodec/common/io/TiledChannel$Tile;->fetch(Ljava/nio/channels/ReadableByteChannel;)V

    iget-object v3, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {v3}, Lorg/jcodec/common/io/TiledChannel$Tile;->eof()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v3, p0, Lorg/jcodec/common/io/TiledChannel;->pos:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, Lorg/jcodec/common/io/TiledChannel;->pos:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_1

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    sub-int/2addr v0, p1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Read: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "TiledChannel"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_3

    iget-object p1, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {p1}, Lorg/jcodec/common/io/TiledChannel$Tile;->eof()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v0

    :goto_1
    return v1
.end method

.method public setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/common/io/TiledChannel;->size()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/io/TiledChannel;->size()J

    move-result-wide p1

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    move-wide p1, v0

    :cond_1
    iput-wide p1, p0, Lorg/jcodec/common/io/TiledChannel;->pos:J

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/io/TiledChannel$Tile;->in(J)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    :cond_2
    const-wide/32 v0, 0x80000

    rem-long v0, p1, v0

    sub-long v0, p1, v0

    iget-object v2, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-virtual {v2, v0, v1}, Lorg/jcodec/common/io/TiledChannel$Tile;->reset(J)V

    iget-object v2, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Seeking to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", tile @"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lorg/jcodec/common/io/TiledChannel;->cur:Lorg/jcodec/common/io/TiledChannel$Tile;

    invoke-static {p1}, Lorg/jcodec/common/io/TiledChannel$Tile;->access$100(Lorg/jcodec/common/io/TiledChannel$Tile;)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TiledChannel"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/TiledChannel;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public truncate(J)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Truncate on HTTP is not supported."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/IOException;

    const-string v0, "Write to HTTP is not supported."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
