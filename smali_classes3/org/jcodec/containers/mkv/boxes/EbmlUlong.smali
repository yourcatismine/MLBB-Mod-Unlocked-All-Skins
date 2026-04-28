.class public Lorg/jcodec/containers/mkv/boxes/EbmlUlong;
.super Lorg/jcodec/containers/mkv/boxes/EbmlBin;
.source "EbmlUlong.java"


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;-><init>([B)V

    const/16 p1, 0x8

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;->data:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static createEbmlUlong([BJ)Lorg/jcodec/containers/mkv/boxes/EbmlUlong;
    .locals 1

    new-instance v0, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;-><init>([B)V

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;->setUlong(J)V

    return-object v0
.end method


# virtual methods
.method public getUlong()J
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public setUlong(J)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUlong;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method
