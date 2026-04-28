.class public Lorg/jcodec/containers/mkv/boxes/EbmlString;
.super Lorg/jcodec/containers/mkv/boxes/EbmlBin;
.source "EbmlString.java"


# instance fields
.field public charset:Ljava/lang/String;


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;-><init>([B)V

    const-string p1, "UTF-8"

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlString;->charset:Ljava/lang/String;

    return-void
.end method

.method public static createEbmlString([BLjava/lang/String;)Lorg/jcodec/containers/mkv/boxes/EbmlString;
    .locals 1

    new-instance v0, Lorg/jcodec/containers/mkv/boxes/EbmlString;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mkv/boxes/EbmlString;-><init>([B)V

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlString;->setString(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlString;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlString;->charset:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlString;->charset:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlString;->data:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :goto_0
    return-void
.end method
