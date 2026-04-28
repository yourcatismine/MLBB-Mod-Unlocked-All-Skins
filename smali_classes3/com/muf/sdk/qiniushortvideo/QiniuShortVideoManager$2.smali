.class final Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$2;
.super Ljava/lang/Object;
.source "QiniuShortVideoManager.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->StartRecordScreen(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "errorCode"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "errorMsg"

    const-string v1, "Unknown error"

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v1, "OnScreenRecordError"

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$100(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReady()V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnScreenRecordReady"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onRecordStarted()V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnScreenRecordStarted"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onRecordStopped()V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnScreenRecordStopped"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
