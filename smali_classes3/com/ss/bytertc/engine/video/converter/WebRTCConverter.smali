.class public Lcom/ss/bytertc/engine/video/converter/WebRTCConverter;
.super Ljava/lang/Object;
.source "WebRTCConverter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertByteI420Frame2WebrtcI420Frame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;
    .locals 12

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq v0, v1, :cond_1

    return-object v2

    :cond_1
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->retain()V

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneData(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneData(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneData(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneLineSize(I)I

    move-result v6

    invoke-virtual {p0, v1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneLineSize(I)I

    move-result v8

    invoke-virtual {p0, v2}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPlaneLineSize(I)I

    move-result v10

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v11, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    invoke-static/range {v3 .. v11}, Lorg/webrtc/JavaI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lorg/webrtc/JavaI420Buffer;

    move-result-object v0

    new-instance v1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result v2

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v3

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    return-object v1
.end method

.method public static convertByteTexFrame2WebrtcTexFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Landroid/os/Looper;)Lorg/webrtc/VideoFrame;
    .locals 10

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    :cond_0
    if-nez p1, :cond_1

    return-object v2

    :cond_1
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v0

    invoke-static {v0}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v0, v1, :cond_2

    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    :goto_0
    move-object v4, v0

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->retain()V

    new-instance v0, Lorg/webrtc/TextureBufferImpl;

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureID()I

    move-result v5

    new-instance v7, Landroid/os/Handler;

    invoke-direct {v7, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v8, Lorg/webrtc/YuvConverter;

    invoke-direct {v8}, Lorg/webrtc/YuvConverter;-><init>()V

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v9, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lorg/webrtc/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Landroid/os/Handler;Lorg/webrtc/YuvConverter;Ljava/lang/Runnable;)V

    new-instance p1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result v1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v2

    invoke-direct {p1, v0, v1, v2, v3}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    return-object p1
.end method
