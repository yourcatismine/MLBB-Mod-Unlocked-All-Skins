.class public Lorg/jcodec/common/VideoEncoder$EncodedFrame;
.super Ljava/lang/Object;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/VideoEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EncodedFrame"
.end annotation


# instance fields
.field private data:Ljava/nio/ByteBuffer;

.field private keyFrame:Z


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->data:Ljava/nio/ByteBuffer;

    iput-boolean p2, p0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->keyFrame:Z

    return-void
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public isKeyFrame()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->keyFrame:Z

    return v0
.end method
