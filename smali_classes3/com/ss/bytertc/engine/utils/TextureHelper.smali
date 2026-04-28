.class public Lcom/ss/bytertc/engine/utils/TextureHelper;
.super Ljava/lang/Object;
.source "TextureHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;
    }
.end annotation


# static fields
.field public static final FORMAT_TEXTURE_2D:I = 0xa

.field public static final FORMAT_TEXTURE_OES:I = 0xb

.field private static final TAG:Ljava/lang/String; = "TextureHelper"

.field private static final TEXTURE_MAX_COUNT:I = 0x4

.field private static TEX_MATRIX:[F

.field private static YUV_TEX_MATRIX:[F


# instance fields
.field private final mEglBase:Lorg/webrtc/EglBase;

.field private mFrameBufferId:I

.field private final mHandler:Landroid/os/Handler;

.field private mHeight:I

.field private mIsQuitting:Z

.field private mIsRelease:Z

.field private mIsTextureInUse:Z

.field private mTextureCnt:I

.field private mTextureDrawer:Lorg/webrtc/GlRectDrawer;

.field private mTextureFreeQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mTextureUsedQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mWidth:I

.field private mYuvConverter:Lorg/webrtc/YuvConverter;

.field private mYuvUploader:Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    new-array v1, v0, [F

    sput-object v1, Lcom/ss/bytertc/engine/utils/TextureHelper;->TEX_MATRIX:[F

    new-array v0, v0, [F

    sput-object v0, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;Landroid/os/Handler;II)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureCnt:I

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-ne v1, v2, :cond_3

    iput p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mWidth:I

    iput p4, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHeight:I

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    sget-object p3, Lcom/ss/bytertc/engine/utils/TextureHelper;->TEX_MATRIX:[F

    invoke-static {p3, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    sget-object p3, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    invoke-static {p3, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    sget-object p3, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    const/high16 p4, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    invoke-static {p3, v0, p4, p4, v1}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    sget-object p3, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    const/high16 p4, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p3, v0, v2, p4, v2}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    sget-object p3, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    const/high16 p4, -0x41000000    # -0.5f

    invoke-static {p3, v0, p4, p4, v1}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    instance-of p3, p1, Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz p3, :cond_0

    check-cast p1, Ljavax/microedition/khronos/egl/EGLContext;

    sget-object p3, Lorg/webrtc/EglBase;->CONFIG_PIXEL_BUFFER:[I

    invoke-static {p1, p3}, Lorg/webrtc/EglBase$-CC;->createEgl10(Ljavax/microedition/khronos/egl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_0
    instance-of p3, p1, Landroid/opengl/EGLContext;

    if-eqz p3, :cond_1

    check-cast p1, Landroid/opengl/EGLContext;

    sget-object p3, Lorg/webrtc/EglBase;->CONFIG_PIXEL_BUFFER:[I

    invoke-static {p1, p3}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_1
    instance-of p3, p1, Lorg/webrtc/EglBase$Context;

    if-eqz p3, :cond_2

    check-cast p1, Lorg/webrtc/EglBase$Context;

    invoke-static {p1}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    :goto_0
    :try_start_0
    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    iget p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mWidth:I

    iget p4, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHeight:I

    invoke-interface {p1, p3, p4}, Lorg/webrtc/EglBase;->createPbufferSurface(II)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->makeCurrent()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    new-array p2, p1, [I

    invoke-static {p1, p2, v0}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    aget p1, p2, v0

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mFrameBufferId:I

    new-instance p1, Lorg/webrtc/GlRectDrawer;

    invoke-direct {p1}, Lorg/webrtc/GlRectDrawer;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureDrawer:Lorg/webrtc/GlRectDrawer;

    new-instance p1, Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    invoke-direct {p1}, Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvUploader:Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    const-string p1, "TextureHelper construct"

    invoke-static {p1}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    iget-object p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p3}, Lorg/webrtc/EglBase;->release()V

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Looper;->quit()V

    throw p1

    :cond_2
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "unknown shareContext:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "TextureHelper must be created on the handler thread"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureDrawer:Lorg/webrtc/GlRectDrawer;

    return-object p0
.end method

.method static synthetic access$002(Lcom/ss/bytertc/engine/utils/TextureHelper;Lorg/webrtc/GlRectDrawer;)Lorg/webrtc/GlRectDrawer;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureDrawer:Lorg/webrtc/GlRectDrawer;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/utils/TextureHelper;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mFrameBufferId:I

    return p0
.end method

.method static synthetic access$1000(Lcom/ss/bytertc/engine/utils/TextureHelper;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->release()V

    return-void
.end method

.method static synthetic access$200()[F
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/TextureHelper;->TEX_MATRIX:[F

    return-object v0
.end method

.method static synthetic access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mWidth:I

    return p0
.end method

.method static synthetic access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHeight:I

    return p0
.end method

.method static synthetic access$500(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvUploader:Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    return-object p0
.end method

.method static synthetic access$600()[F
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/TextureHelper;->YUV_TEX_MATRIX:[F

    return-object v0
.end method

.method static synthetic access$702(Lcom/ss/bytertc/engine/utils/TextureHelper;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsTextureInUse:Z

    return p1
.end method

.method static synthetic access$800(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/YuvConverter;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvConverter:Lorg/webrtc/YuvConverter;

    return-object p0
.end method

.method static synthetic access$802(Lcom/ss/bytertc/engine/utils/TextureHelper;Lorg/webrtc/YuvConverter;)Lorg/webrtc/YuvConverter;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvConverter:Lorg/webrtc/YuvConverter;

    return-object p1
.end method

.method static synthetic access$900(Lcom/ss/bytertc/engine/utils/TextureHelper;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsQuitting:Z

    return p0
.end method

.method public static create(Ljava/lang/String;Landroid/opengl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 8

    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda6;

    move-object v1, v0

    move-object v2, p1

    move-object v3, v7

    move v4, p2

    move v5, p3

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda6;-><init>(Landroid/opengl/EGLContext;Landroid/os/Handler;IILjava/lang/String;)V

    invoke-static {v7, v0}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    return-object p0
.end method

.method public static create(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGLContext;II)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 8

    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p1

    move-object v3, v7

    move v4, p2

    move v5, p3

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda4;-><init>(Ljavax/microedition/khronos/egl/EGLContext;Landroid/os/Handler;IILjava/lang/String;)V

    invoke-static {v7, v0}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    return-object p0
.end method

.method public static create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;II)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 8

    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda1;

    move-object v1, v0

    move-object v2, p1

    move-object v3, v7

    move v4, p2

    move v5, p3

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/EglBase$Context;Landroid/os/Handler;IILjava/lang/String;)V

    invoke-static {v7, v0}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    return-object p0
.end method

.method private generateTexture(III)I
    .locals 2

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureCnt:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;III)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method static synthetic lambda$create$0(Ljavax/microedition/khronos/egl/EGLContext;Landroid/os/Handler;IILjava/lang/String;)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;-><init>(Ljava/lang/Object;Landroid/os/Handler;II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " create failure"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TextureHelper"

    invoke-static {p2, p1, p0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$create$1(Landroid/opengl/EGLContext;Landroid/os/Handler;IILjava/lang/String;)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;-><init>(Ljava/lang/Object;Landroid/os/Handler;II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " create failure"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TextureHelper"

    invoke-static {p2, p1, p0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$create$2(Lorg/webrtc/EglBase$Context;Landroid/os/Handler;IILjava/lang/String;)Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/TextureHelper;-><init>(Ljava/lang/Object;Landroid/os/Handler;II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " create failure"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TextureHelper"

    invoke-static {p2, p1, p0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$releaseTextureID$5(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p0, v1, v2

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method

.method private release()V
    .locals 5

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_5

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsTextureInUse:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsQuitting:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsRelease:Z

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvConverter:Lorg/webrtc/YuvConverter;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/webrtc/YuvConverter;->release()V

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mYuvUploader:Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;->release()V

    :cond_1
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    new-array v4, v0, [I

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v4, v2

    invoke-static {v0, v4, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    new-array v4, v0, [I

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v4, v2

    invoke-static {v0, v4, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    new-array v1, v0, [I

    iget v3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mFrameBufferId:I

    aput v3, v1, v2

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iput v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mFrameBufferId:I

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unexpected release."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Wrong thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public dequeueTexture()I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;[I)V

    invoke-static {v1, v2}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public declared-synchronized dispose()V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "TextureHelper"

    const-string v1, "dispose()"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public drawTexture(III)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/ss/bytertc/engine/utils/TextureHelper$1;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;III)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method public getEglBaseContext()Lorg/webrtc/EglBase$Context;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHeight:I

    return v0
.end method

.method public getNativeEglContext()J
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/EglBase$Context;->getNativeEglContext()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mWidth:I

    return v0
.end method

.method synthetic lambda$dequeueTexture$3$com-ss-bytertc-engine-utils-TextureHelper([I)V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mWidth:I

    iget v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHeight:I

    const/16 v3, 0xde1

    invoke-direct {p0, v3, v0, v2}, Lcom/ss/bytertc/engine/utils/TextureHelper;->generateTexture(III)I

    move-result v0

    aput v0, p1, v1

    if-lez v0, :cond_1

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p1, v1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    aget p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$dispose$7$com-ss-bytertc-engine-utils-TextureHelper()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsQuitting:Z

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsTextureInUse:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->release()V

    :cond_0
    return-void
.end method

.method synthetic lambda$generateTexture$6$com-ss-bytertc-engine-utils-TextureHelper(III)Ljava/lang/Integer;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p1}, Lorg/webrtc/GlUtil;->generateTexture(I)I

    move-result p1

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/16 v3, 0x1908

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    const/4 v9, 0x0

    move v4, p2

    move v5, p3

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/4 p2, 0x0

    invoke-static {v0, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result p3

    if-eqz p3, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_0
    iget p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureCnt:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureCnt:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$queueTexture$4$com-ss-bytertc-engine-utils-TextureHelper(I)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureUsedQueue:Ljava/util/List;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mTextureFreeQueue:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public post(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public queueTexture(I)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda5;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public releaseTextureID(I)V
    .locals 2

    if-lez p1, :cond_1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsQuitting:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mIsRelease:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized textureToYuv(Lorg/webrtc/VideoFrame$TextureBuffer;)Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 3

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    new-array v0, v0, [Lorg/webrtc/VideoFrame$I420Buffer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/ss/bytertc/engine/utils/TextureHelper$3;

    invoke-direct {v2, p0, v0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper$3;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;[Lorg/webrtc/VideoFrame$I420Buffer;Lorg/webrtc/VideoFrame$TextureBuffer;)V

    invoke-static {v1, v2}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public yuvToTexture(Lorg/webrtc/VideoFrame$I420Buffer;I)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureHelper$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper$2;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;ILorg/webrtc/VideoFrame$I420Buffer;)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method
