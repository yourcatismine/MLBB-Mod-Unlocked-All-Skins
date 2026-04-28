.class public Lorg/webrtc/NullBuffer;
.super Ljava/lang/Object;
.source "NullBuffer.java"

# interfaces
.implements Lorg/webrtc/VideoFrame$Buffer;


# instance fields
.field private final height:I

.field private final refCountDelegate:Lorg/webrtc/RefCountDelegate;

.field private final width:I


# direct methods
.method public constructor <init>(IILjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/webrtc/NullBuffer;->width:I

    iput p2, p0, Lorg/webrtc/NullBuffer;->height:I

    new-instance p1, Lorg/webrtc/RefCountDelegate;

    invoke-direct {p1, p3}, Lorg/webrtc/RefCountDelegate;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lorg/webrtc/NullBuffer;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    return-void
.end method


# virtual methods
.method public cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getBufferType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/webrtc/NullBuffer;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/webrtc/NullBuffer;->width:I

    return v0
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/NullBuffer;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {v0}, Lorg/webrtc/RefCountDelegate;->release()V

    return-void
.end method

.method public retain()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/NullBuffer;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {v0}, Lorg/webrtc/RefCountDelegate;->retain()V

    return-void
.end method

.method public scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public toI420()Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic toNV12()Lorg/webrtc/VideoFrame$NV12Buffer;
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$Buffer$-CC;->$default$toNV12(Lorg/webrtc/VideoFrame$Buffer;)Lorg/webrtc/VideoFrame$NV12Buffer;

    move-result-object v0

    return-object v0
.end method
