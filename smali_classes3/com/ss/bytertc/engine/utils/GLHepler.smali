.class public Lcom/ss/bytertc/engine/utils/GLHepler;
.super Ljava/lang/Object;
.source "GLHepler.java"


# static fields
.field private static final DEVICE_RECTANGLE:Ljava/nio/FloatBuffer;

.field private static final TEXTURE_RECTANGLE:Ljava/nio/FloatBuffer;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private frameBufferId:I

.field private handler:Landroid/os/Handler;

.field private mBInit:Z

.field private mEglBase:Lorg/webrtc/EglBase;

.field private final mFragmentShader:Ljava/lang/String;

.field private mGlShader:Lorg/webrtc/GlShader;

.field private final mVertorShader:Ljava/lang/String;

.field private released:Z

.field private shader:Lorg/webrtc/GlShader;

.field private shaderTextureType:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

.field private textureFrameBuffer:Lorg/webrtc/GlTextureFrameBuffer;

.field private final threadChecker:Lorg/webrtc/ThreadUtils$ThreadChecker;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Lorg/webrtc/GlUtil;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    sput-object v1, Lcom/ss/bytertc/engine/utils/GLHepler;->DEVICE_RECTANGLE:Ljava/nio/FloatBuffer;

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Lorg/webrtc/GlUtil;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/ss/bytertc/engine/utils/GLHepler;->TEXTURE_RECTANGLE:Ljava/nio/FloatBuffer;

    return-void

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>(Landroid/opengl/EGLContext;Landroid/os/Handler;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GLHepler"

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mBInit:Z

    iput v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->frameBufferId:I

    const-string v1, "attribute vec4 vPosition;\nattribute vec2 inputTextureCoordinate;\nvarying vec2 textureCoordinate;\n\nvoid main(){gl_Position = vPosition;\ntextureCoordinate = inputTextureCoordinate;\n}\n"

    iput-object v1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mVertorShader:Ljava/lang/String;

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 textureCoordinate;\nuniform samplerExternalOES s_texture;\nvoid main() {  gl_FragColor = texture2D( s_texture, textureCoordinate );\n}"

    iput-object v1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mFragmentShader:Ljava/lang/String;

    new-instance v1, Lorg/webrtc/ThreadUtils$ThreadChecker;

    invoke-direct {v1}, Lorg/webrtc/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->threadChecker:Lorg/webrtc/ThreadUtils$ThreadChecker;

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->released:Z

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->handler:Landroid/os/Handler;

    sget-object v2, Lorg/webrtc/EglBase;->CONFIG_PIXEL_BUFFER:[I

    invoke-static {p1, v2}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mEglBase:Lorg/webrtc/EglBase;

    :try_start_0
    invoke-interface {p1}, Lorg/webrtc/EglBase;->createDummyPbufferSurface()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->makeCurrent()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance p1, Lorg/webrtc/GlTextureFrameBuffer;

    const/16 p2, 0x1908

    invoke-direct {p1, p2}, Lorg/webrtc/GlTextureFrameBuffer;-><init>(I)V

    const/4 p1, 0x1

    new-array p2, p1, [I

    invoke-static {p1, p2, v0}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    aget p1, p2, v0

    iput p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->frameBufferId:I

    invoke-virtual {v1}, Lorg/webrtc/ThreadUtils$ThreadChecker;->detachThread()V

    return-void

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mEglBase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Looper;->quit()V

    throw p1
.end method

.method synthetic constructor <init>(Landroid/opengl/EGLContext;Landroid/os/Handler;Lcom/ss/bytertc/engine/utils/GLHepler$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ss/bytertc/engine/utils/GLHepler;-><init>(Landroid/opengl/EGLContext;Landroid/os/Handler;)V

    return-void
.end method

.method public static create(Ljava/lang/String;Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/utils/GLHepler;
    .locals 2

    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/ss/bytertc/engine/utils/GLHepler$1;

    invoke-direct {v0, p1, v1, p0}, Lcom/ss/bytertc/engine/utils/GLHepler$1;-><init>(Landroid/opengl/EGLContext;Landroid/os/Handler;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/utils/GLHepler;

    return-object p0
.end method

.method private initShader(Lorg/webrtc/VideoFrame$TextureBuffer$Type;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/webrtc/GlShader;->release()V

    :cond_0
    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mBInit:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mBInit:Z

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shaderTextureType:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    new-instance p1, Lorg/webrtc/GlShader;

    const-string v0, "attribute vec4 vPosition;\nattribute vec2 inputTextureCoordinate;\nvarying vec2 textureCoordinate;\n\nvoid main(){gl_Position = vPosition;\ntextureCoordinate = inputTextureCoordinate;\n}\n"

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 textureCoordinate;\nuniform samplerExternalOES s_texture;\nvoid main() {  gl_FragColor = texture2D( s_texture, textureCoordinate );\n}"

    invoke-direct {p1, v0, v1}, Lorg/webrtc/GlShader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    invoke-virtual {p1}, Lorg/webrtc/GlShader;->useProgram()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    const-string/jumbo v0, "s_texture"

    invoke-virtual {p1, v0}, Lorg/webrtc/GlShader;->getUniformLocation(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const-string p1, "Initialize fragment shader uniform values."

    invoke-static {p1}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    const-string/jumbo v0, "vPosition"

    sget-object v1, Lcom/ss/bytertc/engine/utils/GLHepler;->DEVICE_RECTANGLE:Ljava/nio/FloatBuffer;

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v2, v1}, Lorg/webrtc/GlShader;->setVertexAttribArray(Ljava/lang/String;ILjava/nio/FloatBuffer;)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    const-string v0, "inputTextureCoordinate"

    sget-object v1, Lcom/ss/bytertc/engine/utils/GLHepler;->TEXTURE_RECTANGLE:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v0, v2, v1}, Lorg/webrtc/GlShader;->setVertexAttribArray(Ljava/lang/String;ILjava/nio/FloatBuffer;)V

    return-void
.end method


# virtual methods
.method public deliverToTexture2D(IIII[F)V
    .locals 7

    iget-object p5, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/ss/bytertc/engine/utils/GLHepler$$ExternalSyntheticLambda0;

    move-object v0, v6

    move-object v1, p0

    move v2, p4

    move v3, p3

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/ss/bytertc/engine/utils/GLHepler$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/utils/GLHepler;IIII)V

    invoke-static {p5, v6}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$deliverToTexture2D$0$com-ss-bytertc-engine-utils-GLHepler(IIII)V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->threadChecker:Lorg/webrtc/ThreadUtils$ThreadChecker;

    invoke-virtual {v2}, Lorg/webrtc/ThreadUtils$ThreadChecker;->checkIsOnValidThread()V

    iget-boolean v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->released:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->mBInit:Z

    const/16 v3, 0xde1

    const v4, 0x8ce0

    const v5, 0x8d40

    const/4 v6, 0x0

    if-nez v2, :cond_0

    sget-object v2, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    invoke-direct {p0, v2}, Lcom/ss/bytertc/engine/utils/GLHepler;->initShader(Lorg/webrtc/VideoFrame$TextureBuffer$Type;)V

    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    invoke-virtual {v2}, Lorg/webrtc/GlShader;->useProgram()V

    iget v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->frameBufferId:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v5, v4, v3, p1, v6}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    invoke-virtual {v2}, Lorg/webrtc/GlShader;->useProgram()V

    iget v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->frameBufferId:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v5, v4, v3, p1, v6}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    const p1, 0x84c0

    invoke-static {p1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const p1, 0x8d65

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v6, v6, p3, p4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 p2, 0x5

    const/4 p3, 0x4

    invoke-static {p2, v6, p3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    invoke-static {v5, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {p1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "usetime:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v0

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "opnngl ToTexture2D"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "YuvConverter.convert called on released object"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->threadChecker:Lorg/webrtc/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Lorg/webrtc/ThreadUtils$ThreadChecker;->checkIsOnValidThread()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->released:Z

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->shader:Lorg/webrtc/GlShader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/webrtc/GlShader;->release()V

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/GLHepler;->textureFrameBuffer:Lorg/webrtc/GlTextureFrameBuffer;

    invoke-virtual {v0}, Lorg/webrtc/GlTextureFrameBuffer;->release()V

    return-void
.end method
