.class public Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;
.super Lcom/ss/bytertc/engine/video/VideoFrame;
.source "WebrtcWrapperVideoFrame.java"


# instance fields
.field private final cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

.field private final eglContext:Landroid/opengl/EGLContext;

.field private frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

.field private pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field private videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

.field private final webrtcVideoFrame:Lorg/webrtc/VideoFrame;


# direct methods
.method constructor <init>(Lorg/webrtc/VideoFrame$Buffer;Landroid/opengl/EGLContext;J)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    new-instance v1, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    invoke-direct {v1, p3, p4}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;-><init>(J)V

    iput-object v1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    new-instance p3, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;)V

    invoke-virtual {p0, p3}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->setReleaseCallback(Ljava/lang/Runnable;)V

    invoke-direct {p0, p1, p2}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->init(Lorg/webrtc/VideoFrame$Buffer;Landroid/opengl/EGLContext;)V

    return-void
.end method

.method public constructor <init>(Lorg/webrtc/VideoFrame;Landroid/opengl/EGLContext;)V
    .locals 1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->retain()V

    new-instance v0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;Lorg/webrtc/VideoFrame;)V

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->setReleaseCallback(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->init(Lorg/webrtc/VideoFrame$Buffer;Landroid/opengl/EGLContext;)V

    return-void
.end method

.method private init(Lorg/webrtc/VideoFrame$Buffer;Landroid/opengl/EGLContext;)V
    .locals 1

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->getBufferType()I

    move-result p2

    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    sget-object p2, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->retain()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    check-cast p1, Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$TextureBuffer;->getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    move-result-object p1

    sget-object p2, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    if-ne p1, p2, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    goto :goto_0

    :cond_1
    sget-object p2, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->retain()V

    sget-object p1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    :goto_0
    return-void
.end method


# virtual methods
.method public getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getEGLContext()Landroid/opengl/EGLContext;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    return-object v0
.end method

.method public getExternalDataInfo()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->getExternalDataInfo()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame;->getExtendedData()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getHeight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getNumberOfPlanes()I
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-object v0
.end method

.method public getPlaneData(I)Ljava/nio/ByteBuffer;
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return-object v2

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-nez v0, :cond_1

    return-object v2

    :cond_1
    check-cast v0, Lorg/webrtc/VideoFrame$I420Buffer;

    if-nez p1, :cond_2

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataY()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataU()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v1, 0x2

    if-ne p1, v1, :cond_4

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataV()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    :cond_4
    return-object v2
.end method

.method public getPlaneLineSize(I)I
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-nez v0, :cond_1

    return v2

    :cond_1
    check-cast v0, Lorg/webrtc/VideoFrame$I420Buffer;

    if-nez p1, :cond_2

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideY()I

    move-result p1

    return p1

    :cond_2
    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideU()I

    move-result p1

    return p1

    :cond_3
    const/4 v1, 0x2

    if-ne p1, v1, :cond_4

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideV()I

    move-result p1

    return p1

    :cond_4
    return v2
.end method

.method public getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v0

    invoke-static {v0}, Lcom/ss/bytertc/engine/data/VideoRotation;->fromId(I)Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSupplementaryInfo()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->getSupplementaryInfo()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTextureID()I
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-nez v0, :cond_1

    return v2

    :cond_1
    check-cast v0, Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$TextureBuffer;->getTextureId()I

    move-result v0

    return v0
.end method

.method public getTextureMatrix()[F
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return-object v2

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-nez v0, :cond_1

    return-object v2

    :cond_1
    check-cast v0, Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$TextureBuffer;->nativeGetTransFormMatrix()[F

    move-result-object v0

    return-object v0
.end method

.method public getTimeStampUs()J
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->getTimeStampUs()J

    move-result-wide v0

    return-wide v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->webrtcVideoFrame:Lorg/webrtc/VideoFrame;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getWidth()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-video-impl-WebrtcWrapperVideoFrame()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->cppFrameWrapper:Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->release()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->release()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$com-ss-bytertc-engine-video-impl-WebrtcWrapperVideoFrame(Lorg/webrtc/VideoFrame;)V
    .locals 0

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->videoBuffer:Lorg/webrtc/VideoFrame$Buffer;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->release()V

    :cond_0
    return-void
.end method
