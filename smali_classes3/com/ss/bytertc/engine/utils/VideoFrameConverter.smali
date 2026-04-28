.class public Lcom/ss/bytertc/engine/utils/VideoFrameConverter;
.super Ljava/lang/Object;
.source "VideoFrameConverter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VideoFrameConverter"


# instance fields
.field private gl420ConverterNativeHandle:J

.field private glNativeHandle:J

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field private mIsStart:Z

.field private mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mIsStart:Z

    new-instance v0, Landroid/os/HandlerThread;

    const-string/jumbo v1, "video-frame-converter"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mIsStart:Z

    return-void
.end method

.method private getNativeEglContext(Landroid/opengl/EGLContext;)J
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/opengl/EGLContext;->getNativeHandle()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/opengl/EGLContext;->getHandle()I

    move-result p1

    int-to-long v0, p1

    :goto_0
    return-wide v0
.end method

.method private updateEglContext(Landroid/opengl/EGLContext;II)V
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    const-string v1, "VideoFrameConverter"

    const-string v2, "EGL14TextureHelper"

    if-nez v0, :cond_0

    invoke-static {v2, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;->create(Ljava/lang/String;Landroid/opengl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object p2

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->glNativeHandle:J

    const-string p1, "create  egl14 texture helper"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-wide v3, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->glNativeHandle:J

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getWidth()I

    move-result v0

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getHeight()I

    move-result v0

    if-eq v0, p3, :cond_2

    :cond_1
    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->glNativeHandle:J

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dispose()V

    invoke-static {v2, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;->create(Ljava/lang/String;Landroid/opengl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "update egl14Context nativeHandle:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->glNativeHandle:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ,eglContext:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "frame size width:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "height :"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private updateInnerI420Converter(Landroid/opengl/EGLContext;II)Z
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    const-string v1, "VideoFrameConverter"

    if-nez v0, :cond_0

    const-string v0, "EGLBaseTextureHelper"

    invoke-static {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;->create(Ljava/lang/String;Landroid/opengl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object p2

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->gl420ConverterNativeHandle:J

    const-string p1, "create EglBase 420 texture converter"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->gl420ConverterNativeHandle:J

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getNativeEglContext(Landroid/opengl/EGLContext;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->gl420ConverterNativeHandle:J

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dispose()V

    const-string v0, "EGL14TextureConverter"

    invoke-static {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;->create(Ljava/lang/String;Landroid/opengl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object p2

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "update egl14texture converter nativeHandle:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->glNativeHandle:J

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " ,eglContext:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public allocateVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)Lorg/webrtc/VideoFrame;
    .locals 9

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    const-string v3, "VideoFrameConverter"

    if-ne v0, v1, :cond_0

    const-string p1, "allocateVideoFrame only glTexture format is avaliable"

    invoke-static {v3, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$1;->$SwitchMap$com$ss$bytertc$engine$data$VideoPixelFormat:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const-string/jumbo p1, "texture format is not support"

    invoke-static {v3, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_1
    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    :goto_0
    move-object v4, v0

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureID()I

    move-result v5

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v1

    invoke-static {v1}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    move-result-object v6

    move-object v1, v0

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->setEglBaseContext(Lorg/webrtc/EglBase$Context;)V

    new-instance p2, Lorg/webrtc/VideoFrame;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object p3

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result p3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v1

    invoke-direct {p2, v0, p3, v1, v2}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    return-object p2
.end method

.method public declared-synchronized convert2WebrtcI420Frame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;
    .locals 5

    const-string/jumbo v0, "video frame  error frame eglContext14:"

    monitor-enter p0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "VideoFrameConverter"

    const-string v0, "convert2WebrtcI420Frame frame is null"

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v2

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-eq v2, v3, :cond_1

    const-string p1, "VideoFrameConverter"

    const-string v0, "convert2WebrtcI420Frame: pushExternalVideoFrame VideoFrame type is not available"

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v4

    invoke-direct {p0, v2, v3, v4}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->updateInnerI420Converter(Landroid/opengl/EGLContext;II)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1, v0, v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->allocateVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)Lorg/webrtc/VideoFrame;

    move-result-object p1

    new-instance v0, Lorg/webrtc/VideoFrame;

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    invoke-interface {v1}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v1

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v2

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_3
    monitor-exit p0

    return-object v1

    :cond_4
    :goto_0
    :try_start_3
    const-string v2, "VideoFrameConverter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " isStart:"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mIsStart:Z

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized convert2WebrtcTextureFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "VideoFrameConverter"

    const-string v1, "convert2VideoFrame frame is null"

    invoke-static {p1, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v1

    sget-object v2, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-eq v1, v2, :cond_1

    const-string p1, "VideoFrameConverter"

    const-string v1, "pushExternalVideoFrame VideoFrame type is not available"

    invoke-static {p1, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v3

    invoke-direct {p0, v1, v2, v3}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->updateEglContext(Landroid/opengl/EGLContext;II)V

    :cond_2
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->hasReleaseCallback()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    invoke-virtual {p0, p1, v0, v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->allocateVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)Lorg/webrtc/VideoFrame;

    move-result-object v0

    goto/16 :goto_1

    :cond_3
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dequeueTexture()I

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_4

    monitor-exit p0

    return-object v0

    :cond_4
    :try_start_3
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v2

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v2, v3, :cond_5

    const/16 v0, 0xa

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v2

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v2, v3, :cond_6

    const/16 v0, 0xb

    :goto_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureID()I

    move-result v3

    invoke-virtual {v2, v0, v3, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->drawTexture(III)V

    new-instance v0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    sget-object v2, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-direct {v0, v2}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;-><init>(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setColorSpace(Lcom/ss/bytertc/engine/data/ColorSpace;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setTextureID(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getEGLContext()Landroid/opengl/EGLContext;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setEGLContext(Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setTextureMatrix([F)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setWidth(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setHeight(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setRotation(Lcom/ss/bytertc/engine/data/VideoRotation;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setTimeStampUs(J)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    move-result-object p1

    new-instance v2, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/utils/VideoFrameConverter;I)V

    invoke-virtual {p1, v2}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->setReleaseCallback(Ljava/lang/Runnable;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->build()Lcom/ss/bytertc/engine/video/VideoFrame;

    move-result-object p1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    invoke-virtual {p0, p1, v0, v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->allocateVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)Lorg/webrtc/VideoFrame;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_6
    monitor-exit p0

    return-object v0

    :cond_7
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized dispose()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dispose()V

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mI420TextureConverter:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dispose()V

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mIsStart:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getNativeEglContext(Ljavax/microedition/khronos/egl/EGLContext;)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getTextureHelper()Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    return-object v0
.end method

.method synthetic lambda$convert2WebrtcTextureFrame$0$com-ss-bytertc-engine-utils-VideoFrameConverter(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->queueTexture(I)V

    return-void
.end method

.method public declared-synchronized post(Ljava/lang/Runnable;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mIsStart:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
