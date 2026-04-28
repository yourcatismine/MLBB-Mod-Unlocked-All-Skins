.class public Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;
.super Ljava/lang/Object;
.source "RTCVideoProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCVideoProcessor"


# instance fields
.field private mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/video/IVideoProcessor;",
            ">;"
        }
    .end annotation
.end field

.field private mEglbase:Lorg/webrtc/EglBase;

.field private final mHandler:Landroid/os/Handler;

.field mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field private mRtcEngineImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "RTCVideoProcessor"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static check_require_format(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)Z
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static check_src_format(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)Z
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static get_frame_format(Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {p0}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    instance-of v1, v1, Lorg/webrtc/VideoFrame$TextureBuffer;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p0

    check-cast p0, Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-interface {p0}, Lorg/webrtc/VideoFrame$TextureBuffer;->getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    move-result-object p0

    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    :goto_0
    move-object v0, p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    instance-of v1, v1, Lorg/webrtc/NV21Buffer;

    if-eqz v1, :cond_2

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatNV21:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    instance-of v1, v1, Lorg/webrtc/NV12Buffer;

    if-eqz v1, :cond_3

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatNV21:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p0

    instance-of p0, p0, Lorg/webrtc/VideoFrame$I420Buffer;

    if-eqz p0, :cond_4

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    :cond_4
    :goto_1
    return-object v0
.end method

.method static synthetic lambda$processVideoFrameInternal$2(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/video/IVideoProcessor;)Lcom/ss/bytertc/engine/video/VideoFrame;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;-><init>(Lorg/webrtc/VideoFrame;Landroid/opengl/EGLContext;)V

    invoke-virtual {p1, v0}, Lcom/ss/bytertc/engine/video/IVideoProcessor;->processVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lcom/ss/bytertc/engine/video/VideoFrame;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "RTCVideoProcessor"

    const-string/jumbo p1, "return frame if null."

    invoke-static {p0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne p1, v1, :cond_1

    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    :cond_1
    if-eq v0, p0, :cond_2

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    :cond_2
    return-object p0
.end method


# virtual methods
.method byteTextureFrame2WebrtcTextureFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;
    .locals 11

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->updateTextureHelper(II)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    const-string v1, "RTCVideoProcessor"

    if-nez v0, :cond_1

    const-string/jumbo p1, "texture helper is invalid, ToVideoFrame failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->hasReleaseCallback()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v6, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v0

    invoke-static {v0}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    move-result-object v0

    goto :goto_0

    :cond_2
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    :goto_0
    move-object v8, v0

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->retain()V

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v5

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureID()I

    move-result v7

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v9, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v10, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v10, p0, p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;Lcom/ss/bytertc/engine/video/VideoFrame;)V

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->setEglBaseContext(Lorg/webrtc/EglBase$Context;)V

    new-instance v1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v3

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    goto/16 :goto_3

    :cond_3
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v0, v0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dequeueTexture()I

    move-result v7

    if-nez v7, :cond_4

    const-string p1, "failed to get a texture, ToVideoFrame failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_4
    :try_start_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v0, v3, :cond_5

    const/16 v0, 0xb

    goto :goto_1

    :cond_5
    const/16 v0, 0xa

    :goto_1
    iget-object v3, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v3, v3, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureID()I

    move-result v4

    invoke-virtual {v3, v0, v4, v7}, Lcom/ss/bytertc/engine/utils/TextureHelper;->drawTexture(III)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v6, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTextureMatrix()[F

    move-result-object v0

    invoke-static {v0}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    move-result-object v0

    goto :goto_2

    :cond_6
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    :goto_2
    move-object v8, v0

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->retain()V

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getHeight()I

    move-result v5

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v9, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v10, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v10, p0, v7}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;I)V

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->setEglBaseContext(Lorg/webrtc/EglBase$Context;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    new-instance v1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getTimeStampUs()J

    move-result-wide v3

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    :goto_3
    return-object v1

    :catch_0
    const-string p1, "failed to draw to target texture, ToVideoFrame failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object p1, p1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {p1, v7}, Lcom/ss/bytertc/engine/utils/TextureHelper;->queueTexture(I)V

    return-object v2
.end method

.method public dispose()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method public getCustomVideoPreprocessor()Lcom/ss/bytertc/engine/video/IVideoProcessor;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/video/IVideoProcessor;

    :goto_0
    return-object v0
.end method

.method synthetic lambda$byteTextureFrame2WebrtcTextureFrame$3$com-ss-bytertc-engine-handler-RTCVideoProcessor(Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 0

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->release()V

    return-void
.end method

.method synthetic lambda$byteTextureFrame2WebrtcTextureFrame$4$com-ss-bytertc-engine-handler-RTCVideoProcessor(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v0, v0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->queueTexture(I)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->release()V

    return-void
.end method

.method synthetic lambda$dispose$0$com-ss-bytertc-engine-handler-RTCVideoProcessor()V
    .locals 0

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->releaseEGL()V

    return-void
.end method

.method synthetic lambda$registerLocalVideoProcessor$1$com-ss-bytertc-engine-handler-RTCVideoProcessor(Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V
    .locals 2

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->getCustomVideoPreprocessor()Lcom/ss/bytertc/engine/video/IVideoProcessor;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/IVideoProcessor;->onGLEnvRelease()V

    :cond_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->setupEGL()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/video/IVideoProcessor;->onGLEnvInitiated()V

    :cond_1
    return-void
.end method

.method synthetic lambda$toTexture2DFrame$5$com-ss-bytertc-engine-handler-RTCVideoProcessor(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v0, v0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->queueTexture(I)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->release()V

    return-void
.end method

.method processVideoFrame(Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;
    .locals 8

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    const/4 v1, 0x0

    const-string v2, "RTCVideoProcessor"

    if-nez v0, :cond_0

    const-string p1, "engine is invalid, processVideoFrame failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->getCustomVideoPreprocessor()Lcom/ss/bytertc/engine/video/IVideoProcessor;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "custom video preprocessor is invalid, processVideoFrame failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    iget-object v3, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    if-nez v3, :cond_2

    const-string v0, "egl context is invalid, processVideoFrame failed."

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->retain()V

    new-instance v0, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;

    invoke-direct {v0, p1}, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;-><init>(Lorg/webrtc/VideoFrame;)V

    return-object v0

    :cond_2
    invoke-static {p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->get_frame_format(Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v3

    iget-object v4, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    sget-object v5, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v4, v5, :cond_3

    invoke-static {v3}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->check_src_format(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    invoke-interface {v1}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v3

    new-instance v1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v4

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v5

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getFlipState()Z

    move-result v7

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJZ)V

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq v4, v3, :cond_6

    sget-object v4, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$1;->$SwitchMap$com$ss$bytertc$engine$data$VideoPixelFormat:[I

    iget-object v5, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRequiredFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x1

    if-eq v4, v5, :cond_4

    const-string/jumbo p1, "src format should be TEXTURE_2D."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_4
    invoke-virtual {p0, v3, p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->toTexture2DFrame(Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lorg/webrtc/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object v2

    if-nez v2, :cond_5

    return-object v1

    :cond_5
    move-object v1, v2

    goto :goto_0

    :cond_6
    move-object v1, p1

    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->processVideoFrameInternal(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;

    move-result-object v0

    if-eq v1, p1, :cond_7

    invoke-virtual {v1}, Lorg/webrtc/VideoFrame;->release()V

    :cond_7
    return-object v0
.end method

.method processVideoFrameInternal(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;
    .locals 4

    const-string v0, "RTCVideoProcessor"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v3, p2, p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;-><init>(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V

    invoke-static {v2, v3}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ss/bytertc/engine/video/VideoFrame;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez p1, :cond_0

    :try_start_1
    const-string p2, "custom video process return null, processVideoFrameInternal failed."

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object p2

    sget-object v2, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne p2, v2, :cond_1

    invoke-virtual {p0, p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->byteTextureFrame2WebrtcTextureFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object p2

    new-instance v2, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;

    invoke-direct {v2, p2}, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;-><init>(Lorg/webrtc/VideoFrame;)V

    return-object v2

    :cond_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object p2

    sget-object v2, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne p2, v2, :cond_2

    new-instance p2, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;

    invoke-direct {p2, p1}, Lcom/ss/bytertc/engine/video/MultiVideoFrameWrapper;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    return-object p2

    :cond_2
    const-string p2, "custom video process processed_frame type unknown, processVideoFrameInternal failed."

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    move-object p1, v1

    :goto_0
    const-string v2, " failed to do custom video process"

    invoke-static {v0, v2, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    :cond_3
    return-object v1
.end method

.method public registerLocalVideoProcessor(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lcom/ss/bytertc/engine/data/VideoPixelFormat;)I
    .locals 2

    invoke-static {p2}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->check_require_format(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "RTCVideoProcessor"

    const-string p2, "custom video preprocessor setRequiredFormat failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;-><init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method

.method releaseEGL()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->getCustomVideoPreprocessor()Lcom/ss/bytertc/engine/video/IVideoProcessor;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/video/IVideoProcessor;->onGLEnvRelease()V

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->makeCurrent()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    return-void
.end method

.method setupEGL()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    const-string v1, "RTCVideoProcessor"

    if-eqz v0, :cond_1

    const/16 v2, 0x11

    new-array v2, v2, [I

    fill-array-data v2, :array_0

    :try_start_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getEGLContext()Lorg/webrtc/EglBase;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v0

    invoke-static {v0, v2}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;[I)Lorg/webrtc/EglBase;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->createDummyPbufferSurface()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->makeCurrent()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    invoke-interface {v2}, Lorg/webrtc/EglBase;->release()V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mEglbase:Lorg/webrtc/EglBase;

    const-string v2, " failed to create mEglbase"

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void

    :cond_1
    const-string v0, "engine is invalid, initEGL failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 4
        0x3040
        0x4
        0x3033
        0x1
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x8
        0x3026
        0x8
        0x3038
    .end array-data
.end method

.method toTexture2DFrame(Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lorg/webrtc/VideoFrame;)Lorg/webrtc/VideoFrame;
    .locals 12

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->retain()V

    return-object p2

    :cond_0
    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getWidth()I

    move-result v1

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getHeight()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->updateTextureHelper(II)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    const-string v2, "RTCVideoProcessor"

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const-string/jumbo p1, "texture helper is invalid, toTexture2DFrame failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :cond_1
    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dequeueTexture()I

    move-result v8

    if-nez v8, :cond_2

    const-string p1, "failed to get a texture, toTexture2DFrame failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :cond_2
    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$1;->$SwitchMap$com$ss$bytertc$engine$data$VideoPixelFormat:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1, p1, v8}, Lcom/ss/bytertc/engine/utils/TextureHelper;->yuvToTexture(Lorg/webrtc/VideoFrame$I420Buffer;I)V

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->release()V

    goto :goto_0

    :cond_3
    move-object p1, v0

    check-cast p1, Lorg/webrtc/VideoFrame$I420Buffer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1, p1, v8}, Lcom/ss/bytertc/engine/utils/TextureHelper;->yuvToTexture(Lorg/webrtc/VideoFrame$I420Buffer;I)V

    goto :goto_0

    :cond_4
    move-object p1, v0

    check-cast p1, Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$TextureBuffer;->getTransformMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    iget-object v4, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v4, v4, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$TextureBuffer;->getTextureId()I

    move-result p1

    const/16 v5, 0xb

    invoke-virtual {v4, v5, p1, v8}, Lcom/ss/bytertc/engine/utils/TextureHelper;->drawTexture(III)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v1

    :goto_0
    if-nez v3, :cond_5

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    move-object v9, p1

    goto :goto_1

    :cond_5
    move-object v9, v3

    :goto_1
    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->retain()V

    new-instance v2, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getWidth()I

    move-result v5

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getHeight()I

    move-result v6

    sget-object v7, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v10, p1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v11, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v11, p0, v8}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda4;-><init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;I)V

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object p1, p1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->setEglBaseContext(Lorg/webrtc/EglBase$Context;)V

    new-instance p1, Lorg/webrtc/VideoFrame;

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v3

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v4

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->getFlipState()Z

    move-result v6

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJZ)V

    return-object p1

    :catch_0
    const-string p1, "failed to draw, toTexture2DFrame failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method updateTextureHelper(II)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getWidth()I

    move-result v1

    if-ne v1, p1, :cond_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    iget-object v1, v1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getHeight()I

    move-result v1

    if-eq v1, p2, :cond_2

    :cond_1
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getEGLContext()Lorg/webrtc/EglBase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {p1, p2, v0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->create(IILorg/webrtc/EglBase;)Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->mTxtHelperRef:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    :cond_2
    return-void
.end method
