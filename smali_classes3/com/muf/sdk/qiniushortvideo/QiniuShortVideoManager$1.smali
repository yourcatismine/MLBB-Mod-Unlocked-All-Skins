.class final Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$1;
.super Ljava/lang/Object;
.source "QiniuShortVideoManager.java"

# interfaces
.implements Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->ReqeustScreenCapture(Landroid/app/Activity;)V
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
.method public onResult(Z)V
    .locals 2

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

    const-string v1, "OnScreenRecordScreenPermission"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
