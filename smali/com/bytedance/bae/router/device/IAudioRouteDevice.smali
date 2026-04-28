.class public abstract Lcom/bytedance/bae/router/device/IAudioRouteDevice;
.super Ljava/lang/Object;
.source "IAudioRouteDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/device/IAudioRouteDevice$RoutingDeviceType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "IAudioRouterDevice"


# instance fields
.field protected mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    return-void
.end method

.method public static getAudioManager()Landroid/media/AudioManager;
    .locals 3

    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "IAudioRouterDevice"

    if-eqz v0, :cond_1

    const-string v2, "audio"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "getAudioManager failed. return null."

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "getAudioManager failed. reason: Context is null obj. return null"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getContext()Landroid/content/Context;
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0

    :cond_0
    const-string v0, "IAudioRouterDevice"

    const-string v1, "getContext failed. return null."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static modeToString(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const-string p0, "MODE_INVALID"

    return-object p0

    :cond_0
    const-string p0, "MODE_IN_COMMUNICATION"

    return-object p0

    :cond_1
    const-string p0, "MODE_IN_CALL"

    return-object p0

    :cond_2
    const-string p0, "MODE_RINGTONE"

    return-object p0

    :cond_3
    const-string p0, "MODE_NORMAL"

    return-object p0
.end method


# virtual methods
.method protected abstract activeDevice()V
.end method

.method public abstract getDeviceName()Ljava/lang/String;
.end method

.method protected release()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    :cond_0
    return-void
.end method
