.class public Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;
.super Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AacAudioTagHeader"
.end annotation


# instance fields
.field private packetType:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;-><init>(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)V

    iput p3, p0, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;->packetType:I

    return-void
.end method


# virtual methods
.method public getPacketType()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;->packetType:I

    return v0
.end method
