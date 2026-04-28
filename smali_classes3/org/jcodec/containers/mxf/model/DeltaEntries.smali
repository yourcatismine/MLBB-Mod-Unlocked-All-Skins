.class public Lorg/jcodec/containers/mxf/model/DeltaEntries;
.super Ljava/lang/Object;
.source "DeltaEntries.java"


# instance fields
.field private elementData:[I

.field private posTabIdx:[B

.field private slice:[B


# direct methods
.method public constructor <init>([B[B[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mxf/model/DeltaEntries;->posTabIdx:[B

    iput-object p2, p0, Lorg/jcodec/containers/mxf/model/DeltaEntries;->slice:[B

    iput-object p3, p0, Lorg/jcodec/containers/mxf/model/DeltaEntries;->elementData:[I

    return-void
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mxf/model/DeltaEntries;
    .locals 7

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-array v2, v0, [B

    new-array v3, v0, [B

    new-array v4, v0, [I

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    aput-byte v6, v2, v5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    aput-byte v6, v3, v5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    aput v6, v4, v5

    add-int/lit8 v6, v1, -0x6

    invoke-static {p0, v6}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/containers/mxf/model/DeltaEntries;

    invoke-direct {p0, v2, v3, v4}, Lorg/jcodec/containers/mxf/model/DeltaEntries;-><init>([B[B[I)V

    return-object p0
.end method
