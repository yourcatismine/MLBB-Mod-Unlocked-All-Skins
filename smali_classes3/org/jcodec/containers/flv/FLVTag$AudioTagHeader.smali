.class public Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;
.super Lorg/jcodec/containers/flv/FLVTag$TagHeader;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioTagHeader"
.end annotation


# instance fields
.field private audioFormat:Lorg/jcodec/common/AudioFormat;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/flv/FLVTag$TagHeader;-><init>(Lorg/jcodec/common/Codec;)V

    iput-object p2, p0, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->audioFormat:Lorg/jcodec/common/AudioFormat;

    return-void
.end method


# virtual methods
.method public getAudioFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->audioFormat:Lorg/jcodec/common/AudioFormat;

    return-object v0
.end method
