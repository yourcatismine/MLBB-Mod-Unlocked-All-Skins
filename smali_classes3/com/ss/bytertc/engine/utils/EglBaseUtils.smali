.class public Lcom/ss/bytertc/engine/utils/EglBaseUtils;
.super Ljava/lang/Object;
.source "EglBaseUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createEGLBase(Landroid/opengl/EGLContext;)Lorg/webrtc/EglBase;
    .locals 1

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq p0, v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p0, v0}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    sget-object p0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p0}, Lorg/webrtc/EglBase$-CC;->createEgl14([I)Lorg/webrtc/EglBase;

    move-result-object p0

    return-object p0
.end method

.method public static getCurrentContext()Landroid/opengl/EGLContext;
    .locals 1

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v0

    return-object v0
.end method

.method public static getEGLBaseContext(Lorg/webrtc/EglBase;)Lorg/webrtc/EglBase$Context;
    .locals 0

    invoke-interface {p0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p0

    return-object p0
.end method

.method public static getNativeContextFromEGLBaseContext(Lorg/webrtc/EglBase$Context;)J
    .locals 2

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lorg/webrtc/EglBase$Context;->getNativeEglContext()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static releaseEGLBase(Lorg/webrtc/EglBase;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lorg/webrtc/EglBase;->release()V

    :cond_0
    return-void
.end method
