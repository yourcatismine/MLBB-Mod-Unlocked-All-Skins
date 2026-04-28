.class public Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;
.super Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AvcVideoTagHeader"
.end annotation


# instance fields
.field private avcPacketType:B

.field private compOffset:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/Codec;IBI)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;-><init>(Lorg/jcodec/common/Codec;I)V

    iput-byte p3, p0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->avcPacketType:B

    iput p4, p0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->compOffset:I

    return-void
.end method


# virtual methods
.method public getAvcPacketType()B
    .locals 1

    iget-byte v0, p0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->avcPacketType:B

    return v0
.end method

.method public getCompOffset()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->compOffset:I

    return v0
.end method
