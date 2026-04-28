.class public Lcom/ss/bytertc/engine/RtcSharedContext;
.super Ljava/lang/Object;
.source "RtcSharedContext.java"


# static fields
.field private static mPackageName:Ljava/lang/String;

.field private static mRootEglBase:Lorg/webrtc/EglBase;

.field private static mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

.field private static nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/base/utils/RtcContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static getEGLContext()Lorg/webrtc/EglBase;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    return-object v0
.end method

.method public static getNativeEGLContext()J
    .locals 2

    invoke-static {}, Lcom/ss/bytertc/engine/RtcSharedContext;->getTextureHelper()Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getNativeEglContext()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/EglBase$Context;->getNativeEglContext()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public static getRtcPackageName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mPackageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public static getTextureHelper()Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->getTextureHelper()Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object v0

    return-object v0
.end method

.method public static getVideoFrameConverter()Lcom/ss/bytertc/engine/utils/VideoFrameConverter;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    return-object v0
.end method

.method public static httpGetAsync(Ljava/lang/String;III)V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    if-nez v0, :cond_0

    const-string p0, "bytertc"

    const-string p1, "native http client has not been init!"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;-><init>()V

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setCallbackId(I)V

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setClientId(I)V

    sget-object p2, Lcom/ss/bytertc/engine/RtcSharedContext;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    invoke-interface {p2, p0, v0, p1}, Lcom/ss/bytertc/engine/RTCHttpClient;->GetAsync(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCHttpClient$RtcHttpCallback;I)V

    return-void
.end method

.method public static httpPostAsync(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 3

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    const-string v1, "bytertc"

    if-nez v0, :cond_0

    const-string p0, "native http client has not been init!"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "http in java called, callback Id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;-><init>()V

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setCallbackId(I)V

    invoke-virtual {v0, p4}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setClientId(I)V

    sget-object p3, Lcom/ss/bytertc/engine/RtcSharedContext;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    invoke-interface {p3, p0, p1, v0, p2}, Lcom/ss/bytertc/engine/RTCHttpClient;->PostAsync(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/RTCHttpClient$RtcHttpCallback;I)V

    return-void
.end method

.method public static initEglContext(Ljava/lang/Object;)Z
    .locals 1

    if-nez p0, :cond_0

    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p0, Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_1

    check-cast p0, Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p0, v0}, Lorg/webrtc/EglBase$-CC;->createEgl10(Ljavax/microedition/khronos/egl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_1
    instance-of v0, p0, Landroid/opengl/EGLContext;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/opengl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p0, v0}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_2
    instance-of v0, p0, Lorg/webrtc/EglBase;

    if-eqz v0, :cond_3

    check-cast p0, Lorg/webrtc/EglBase;

    invoke-interface {p0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p0

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p0, v0}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;[I)Lorg/webrtc/EglBase;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_3
    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/base/utils/RtcContextUtils;->initialize(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mPackageName:Ljava/lang/String;

    return-void
.end method

.method public static releaseEglContext()V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;

    :cond_0
    return-void
.end method

.method public static declared-synchronized setHttpClient(Lcom/ss/bytertc/engine/RTCHttpClient;)V
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RtcSharedContext;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setRootEglBase(Lorg/webrtc/EglBase;)V
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RtcSharedContext;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mRootEglBase:Lorg/webrtc/EglBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setVideoFrameConverter(Lcom/ss/bytertc/engine/utils/VideoFrameConverter;)V
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RtcSharedContext;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/ss/bytertc/engine/RtcSharedContext;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
