.class public Lorg/webrtc/VideoStream;
.super Ljava/lang/Object;
.source "VideoStream.java"

# interfaces
.implements Lorg/webrtc/RefCounted;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/VideoStream$Buffer;
    }
.end annotation


# instance fields
.field private final buffer:Lorg/webrtc/VideoStream$Buffer;

.field private final height:I

.field private final width:I


# direct methods
.method public constructor <init>(Lorg/webrtc/VideoStream$Buffer;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoStream;->buffer:Lorg/webrtc/VideoStream$Buffer;

    iput p2, p0, Lorg/webrtc/VideoStream;->width:I

    iput p3, p0, Lorg/webrtc/VideoStream;->height:I

    return-void
.end method

.method public static allocateDirectByteBuffer(I)Ljava/nio/ByteBuffer;
    .locals 0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBuffer()Lorg/webrtc/VideoStream$Buffer;
    .locals 1

    iget-object v0, p0, Lorg/webrtc/VideoStream;->buffer:Lorg/webrtc/VideoStream$Buffer;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/webrtc/VideoStream;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/webrtc/VideoStream;->width:I

    return v0
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/VideoStream;->buffer:Lorg/webrtc/VideoStream$Buffer;

    invoke-interface {v0}, Lorg/webrtc/VideoStream$Buffer;->release()V

    return-void
.end method

.method public retain()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/VideoStream;->buffer:Lorg/webrtc/VideoStream$Buffer;

    invoke-interface {v0}, Lorg/webrtc/VideoStream$Buffer;->retain()V

    return-void
.end method
