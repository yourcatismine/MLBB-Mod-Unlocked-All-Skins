.class public Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;
.super Lorg/jcodec/containers/flv/FLVTag$TagHeader;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoTagHeader"
.end annotation


# instance fields
.field private frameType:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/Codec;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/flv/FLVTag$TagHeader;-><init>(Lorg/jcodec/common/Codec;)V

    iput p2, p0, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->frameType:I

    return-void
.end method


# virtual methods
.method public getFrameType()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->frameType:I

    return v0
.end method
