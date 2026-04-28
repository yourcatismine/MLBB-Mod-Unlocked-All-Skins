.class Lcom/moba/unityplugin/SocialGooglePlay$1;
.super Ljava/lang/Object;
.source "SocialGooglePlay.java"

# interfaces
.implements Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlay;->InitSocialGooglePlay(Landroid/app/Activity;Ljava/lang/String;)V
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
.method public onSignInFailed(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    const-string p1, "Unkhown Error"

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$100()Lcom/moba/unityplugin/SocialGooglePlayHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->getTokenType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OnSetTokenType"

    invoke-static {v0, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnSignInFailed"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSignInSilently()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$100()Lcom/moba/unityplugin/SocialGooglePlayHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->getTokenType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OnSetTokenType"

    invoke-static {v0, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnLightLoginSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onSignInSucceeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$100()Lcom/moba/unityplugin/SocialGooglePlayHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->getTokenType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OnSetTokenType"

    invoke-static {v0, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnSetEmail"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "OnSetAccount"

    invoke-static {p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnSetToken"

    invoke-static {p1, p2, p3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SocialGooglePlay;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnSignInSucceeded"

    const-string p3, ""

    invoke-static {p1, p2, p3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
