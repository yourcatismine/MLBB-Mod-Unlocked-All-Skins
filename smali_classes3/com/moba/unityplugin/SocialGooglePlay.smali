.class public Lcom/moba/unityplugin/SocialGooglePlay;
.super Ljava/lang/Object;
.source "SocialGooglePlay.java"


# static fields
.field private static final ERROR_NO_ACCOUNT:Ljava/lang/String; = "ERROR_NO_ACCOUNT"

.field private static final ERROR_UNINIT:Ljava/lang/String; = "ERROR_UNINIT"

.field private static final TAG:Ljava/lang/String; = "SocialGooglePlay"

.field private static mClientId:Ljava/lang/String; = "32185451874-32i428tq5sf23mimf0jrqc0f3lnt04nd.apps.googleusercontent.com"

.field private static mContext:Landroid/content/Context; = null

.field private static mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper; = null

.field private static mUnityGameObject:Ljava/lang/String; = ""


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

.method public static ChooseAccount()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/SocialGooglePlay$2;

    invoke-direct {v0}, Lcom/moba/unityplugin/SocialGooglePlay$2;-><init>()V

    sget-object v1, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {v1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->chooseAccount(Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const-string v1, "ERROR_UNINIT"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/SocialGooglePlay;->_onChooseAccountCallback(ZLjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static Init(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "SocialGooglePlay, Init, Error: parameters is null"

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const-string v0, "clientId"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, ""

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SocialGooglePlay, Init, clientId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    sput-object p0, Lcom/moba/unityplugin/SocialGooglePlay;->mClientId:Ljava/lang/String;

    :cond_4
    return-void
.end method

.method public static InitSocialGooglePlay(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    sput-object p0, Lcom/moba/unityplugin/SocialGooglePlay;->mContext:Landroid/content/Context;

    sput-object p1, Lcom/moba/unityplugin/SocialGooglePlay;->mUnityGameObject:Ljava/lang/String;

    new-instance p1, Lcom/moba/unityplugin/SocialGooglePlayHelper;

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mClientId:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object p1, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    new-instance p0, Lcom/moba/unityplugin/SocialGooglePlay$1;

    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlay$1;-><init>()V

    invoke-virtual {p1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->setSignInListener(Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;)V

    return-void
.end method

.method public static Login()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->setNeedConnectGame(Z)V

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signIn()V

    return-void
.end method

.method public static LoginWithoutToken()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->setNeedConnectGame(Z)V

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->ResetCloseReconnectFlag()V

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signInSilently()V

    return-void
.end method

.method public static Logout()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signOut()V

    return-void
.end method

.method public static OnActivityResult(IILandroid/content/Intent;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1, p2}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public static RevokeAccess()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->revokeAccess()V

    return-void
.end method

.method public static ShowAchievements()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->showAchievements()V

    return-void
.end method

.method public static ShowLeaderboard(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->showLeaderboard(Ljava/lang/String;)V

    return-void
.end method

.method public static SubmitScore(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->submitScore(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static UnlockAchievement(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->unlockAchievement(Ljava/lang/String;)V

    return-void
.end method

.method private static _onChooseAccountCallback(ZLjava/lang/String;)V
    .locals 2

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    new-instance p1, Ljava/lang/String;

    const-string v0, "SocialGooglePlay, onChooseAccountCallback, error: undefined error"

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onChooseAccountCallback, success: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", errorMsg: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SocialGooglePlay"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object p0, Lcom/moba/unityplugin/SocialGooglePlay;->mUnityGameObject:Ljava/lang/String;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/moba/unityplugin/SocialGooglePlay;->mUnityGameObject:Ljava/lang/String;

    const-string v0, "onChooseGooglePlayAccount"

    invoke-static {p0, v0, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mUnityGameObject:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Lcom/moba/unityplugin/SocialGooglePlayHelper;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialGooglePlay;->mSocialGooglePlayHelper:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    return-object v0
.end method

.method static synthetic access$200(ZLjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlay;->_onChooseAccountCallback(ZLjava/lang/String;)V

    return-void
.end method

.method public static isGooglePlayServicesAvailable()Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/SocialGooglePlay;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SocialGooglePlay, isGooglePlayServicesAvailable, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
