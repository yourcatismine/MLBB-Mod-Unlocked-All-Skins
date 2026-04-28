.class final Lorg/jcodec/codecs/common/biari/BitIO$1;
.super Lorg/jcodec/platform/BaseOutputStream;
.source "BitIO.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/codecs/common/biari/BitIO;->outputFromArray([B)Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field ptr:I

.field final synthetic val$bytes:[B


# direct methods
.method constructor <init>([B)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/common/biari/BitIO$1;->val$bytes:[B

    invoke-direct {p0}, Lorg/jcodec/platform/BaseOutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method protected writeByte(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/codecs/common/biari/BitIO$1;->ptr:I

    iget-object v1, p0, Lorg/jcodec/codecs/common/biari/BitIO$1;->val$bytes:[B

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/jcodec/codecs/common/biari/BitIO$1;->ptr:I

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Buffer is full"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
