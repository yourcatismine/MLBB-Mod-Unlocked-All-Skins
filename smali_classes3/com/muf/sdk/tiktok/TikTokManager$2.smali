.class Lcom/muf/sdk/tiktok/TikTokManager$2;
.super Ljava/lang/Object;
.source "TikTokManager.java"

# interfaces
.implements Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/tiktok/TikTokManager;->Login()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(ILjava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    const-string p2, "Unknown error"

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "errorCode"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "errorMsg"

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnTikTokLoginFailed"

    invoke-static {v0}, Lcom/muf/sdk/tiktok/TikTokManager;->convertJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSucceeded(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTokManager;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnTikTokLoginSucceeded"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
