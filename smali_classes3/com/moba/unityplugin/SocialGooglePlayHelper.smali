.class public Lcom/moba/unityplugin/SocialGooglePlayHelper;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;,
        Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;,
        Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;
    }
.end annotation


# static fields
.field private static final RC_ACHIEVEMENT_UI:I = 0x232b

.field private static final RC_LEADERBOARD_UI:I = 0x232c

.field private static final RC_SIGN_IN:I = 0x2329

.field private static final TAG:Ljava/lang/String; = "SocialGooglePlayHelper"

.field public static final kTokenTypeOAuth2:Ljava/lang/String; = "google"

.field public static final kTokenTypePlus:Ljava/lang/String; = "google+"


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

.field private mClientId:Ljava/lang/String;

.field private mCloseReconnectFlag:Z

.field private mEmail:Ljava/lang/String;

.field private mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

.field private mId:Ljava/lang/String;

.field private mIdToken:Ljava/lang/String;

.field private mIsSignInSilently:Z

.field private mIsSignOutPending:Z

.field private mIsSignedIn:Z

.field private mNeedConnectGame:Z

.field private mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

.field private mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

.field private mRetryCounter:I

.field private mRetryMAXCounter:I

.field private mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mClientId:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mEmail:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mId:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIdToken:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mCloseReconnectFlag:Z

    iput v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryCounter:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryMAXCounter:I

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mClientId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mCloseReconnectFlag:Z

    return p0
.end method

.method static synthetic access$002(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mCloseReconnectFlag:Z

    return p1
.end method

.method static synthetic access$100(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryCounter:I

    return p0
.end method

.method static synthetic access$1000(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/moba/unityplugin/SocialGooglePlayHelper;Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    return-object p1
.end method

.method static synthetic access$102(Lcom/moba/unityplugin/SocialGooglePlayHelper;I)I
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryCounter:I

    return p1
.end method

.method static synthetic access$200(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryMAXCounter:I

    return p0
.end method

.method static synthetic access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    return-object p0
.end method

.method static synthetic access$400(Lcom/moba/unityplugin/SocialGooglePlayHelper;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->handleSignIn(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    return-void
.end method

.method static synthetic access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onSignInFailed(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$700(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    return p0
.end method

.method static synthetic access$802(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    return p1
.end method

.method static synthetic access$902(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    return p1
.end method

.method private createGoogleApiClient()Lcom/google/android/gms/common/api/GoogleApiClient;
    .locals 5

    const-string v0, "SocialGooglePlayHelper"

    new-instance v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v2, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    invoke-virtual {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestEmail()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestId()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mClientId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestIdToken(Ljava/lang/String;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/google/android/gms/games/Games;->SCOPE_GAMES:Lcom/google/android/gms/common/api/Scope;

    const/4 v3, 0x0

    new-array v3, v3, [Lcom/google/android/gms/common/api/Scope;

    invoke-virtual {v1, v2, v3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    :cond_0
    invoke-virtual {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    iget-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;-><init>(Landroid/content/Context;)V

    sget-object v3, Lcom/google/android/gms/auth/api/Auth;->GOOGLE_SIGN_IN_API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v2, v3, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addApi(Lcom/google/android/gms/common/api/Api;Lcom/google/android/gms/common/api/Api$ApiOptions$HasOptions;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    iget-boolean v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/gms/games/Games;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addApi(Lcom/google/android/gms/common/api/Api;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES:Lcom/google/android/gms/common/api/Scope;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addScope(Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const v3, 0x1020002

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->setViewForPopups(Landroid/view/View;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    const/16 v1, 0x31

    invoke-virtual {v2, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->setGravityForPopups(I)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createGoogleApiClient, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "createGoogleApiClient, builder: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v2}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->build()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    return-object v0
.end method

.method private handleSignIn(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    .locals 4

    const-string v0, "SocialGooglePlayHelper"

    const-string v1, "handleSignIn, email: "

    :try_start_0
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getEmail()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mEmail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-nez v2, :cond_0

    :try_start_1
    iput-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mEmail:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mId:Ljava/lang/String;

    if-nez v2, :cond_1

    iput-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mId:Ljava/lang/String;

    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getIdToken()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIdToken:Ljava/lang/String;

    if-nez p1, :cond_2

    iput-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIdToken:Ljava/lang/String;

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mEmail:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", id: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", idToken: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIdToken:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onSignInSucceeded()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleSignIn, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onSignInFailed(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private onChooseAccount(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;->onChoose(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    :cond_0
    return-void
.end method

.method private onChooseCanceled()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;->onCancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    :cond_0
    return-void
.end method

.method private onSignInFailed(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, "Unkhown Error"

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSignInFailed, errorMsg: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SocialGooglePlayHelper"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;->onSignInFailed(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private onSignInSucceeded()V
    .locals 5

    const-string v0, "SocialGooglePlayHelper"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    sget-object v2, Lcom/google/android/gms/games/Games;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/common/api/GoogleApiClient;->hasConnectedApi(Lcom/google/android/gms/common/api/Api;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSignInSucceeded, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSignInSucceeded, isSignInSilently: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", hasConnectedGames: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;

    if-eqz v0, :cond_3

    iget-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    if-eqz v2, :cond_2

    invoke-interface {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;->onSignInSilently()V

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mEmail:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mId:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIdToken:Ljava/lang/String;

    invoke-interface {v0, v2, v3, v4}, Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;->onSignInSucceeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    if-eqz v0, :cond_4

    if-nez v1, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect(I)V

    :cond_4
    return-void
.end method


# virtual methods
.method public ResetCloseReconnectFlag()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mCloseReconnectFlag:Z

    iput v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mRetryCounter:I

    return-void
.end method

.method public chooseAccount()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->chooseAccount(Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;)V

    return-void
.end method

.method public chooseAccount(Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;)V
    .locals 10

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "chooseAccount, isSignOutPending: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->clearDefaultAccountAndReconnect()Lcom/google/android/gms/common/api/PendingResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chooseAccount, clearDefaultAccountAndReconnect, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mChooseAccountCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;

    :try_start_1
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v0, "com.google"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lcom/google/android/gms/common/AccountPicker;->newChooseAccountIntent(Landroid/accounts/Account;Ljava/util/ArrayList;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v0

    const/16 v2, 0x26

    invoke-virtual {p1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "chooseAccount, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onChooseCanceled()V

    :goto_1
    return-void
.end method

.method public getTokenType()Ljava/lang/String;
    .locals 1

    const-string v0, "google"

    return-object v0
.end method

.method public isSignedIn()Z
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult, requestCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", responseCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", data: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SocialGooglePlayHelper"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 v0, 0x26

    if-ne p1, v0, :cond_5

    const/4 p1, -0x1

    if-ne p2, p1, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "authAccount"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onActivityResult, requestCode: REQUEST_GOOGLEPLAY_ACCOUNT_PICKER, accountName: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "onActivityResult, requestCode: REQUEST_GOOGLEPLAY_ACCOUNT_PICKER, accountName: null"

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_2
    const-string p1, ""

    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onChooseAccount(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onChooseCanceled()V

    goto :goto_2

    :cond_5
    const/16 p2, 0x2329

    if-ne p1, p2, :cond_8

    sget-object p1, Lcom/google/android/gms/auth/api/Auth;->GoogleSignInApi:Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;

    invoke-interface {p1, p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;->getSignInResultFromIntent(Landroid/content/Intent;)Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->isSuccess()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->getSignInAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->handleSignIn(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    goto :goto_2

    :cond_6
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "status: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", statusMessage: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->getStatusMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_7
    const-string p1, "Unkhown Error"

    :goto_1
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onSignInFailed(Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void
.end method

.method public revokeAccess()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->revokeAccess(Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)V

    return-void
.end method

.method public revokeAccess(Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)V
    .locals 3

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result p1

    const-string v0, "SocialGooglePlayHelper"

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "revokeAccess, isSignedIn: false"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    if-eqz p1, :cond_1

    invoke-interface {p1, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_1
    return-void

    :cond_2
    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    if-eqz p1, :cond_3

    const/4 v2, 0x1

    invoke-interface {p1, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iput-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnRevokeAccessCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_3
    :try_start_0
    sget-object p1, Lcom/google/android/gms/auth/api/Auth;->GoogleSignInApi:Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {p1, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;->revokeAccess(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$6;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$6;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {p1, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "revokeAccess, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public setNeedConnectGame(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mNeedConnectGame:Z

    return-void
.end method

.method public setSignInListener(Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;

    return-void
.end method

.method public showAchievements()V
    .locals 4

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showAchievements, isSignedIn: false"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showAchievements, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public showLeaderboard(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "showLeaderboard, isSignedIn: false"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$8;

    invoke-direct {v2, p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$8;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "showLeaderboard, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public signIn()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "signIn, isSignOutPending: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SocialGooglePlayHelper"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->onSignInSucceeded()V

    return-void

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->createGoogleApiClient()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$3;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$3;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$4;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$4;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect(I)V

    return-void
.end method

.method public signInSilently()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "signInSilently, isSignOutPending: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SocialGooglePlayHelper"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mSignInListener:Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;->onSignInSilently()V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignInSilently:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    invoke-direct {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->createGoogleApiClient()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect(I)V

    return-void
.end method

.method public signOut()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signOut(Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)V

    return-void
.end method

.method public signOut(Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)V
    .locals 6

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "signOut, isSignOutPending: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    if-nez p1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string/jumbo p1, "signOut, isSignedIn: false"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    if-eqz p1, :cond_2

    invoke-interface {p1, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_2
    return-void

    :cond_3
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    iget-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const-string/jumbo v4, "signOut, completed"

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_6

    :try_start_0
    sget-object p1, Lcom/google/android/gms/auth/api/Auth;->GoogleSignInApi:Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;

    iget-object v3, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {p1, v3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;->signOut(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object p1

    new-instance v3, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;

    invoke-direct {v3, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V

    invoke-virtual {p1, v3}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "signOut, Throwable: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    if-eqz p1, :cond_5

    invoke-interface {p1, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_5
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {v1, v4}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignOutPending:Z

    iput-boolean v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mIsSignedIn:Z

    iget-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    if-eqz v2, :cond_7

    invoke-interface {v2, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iput-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mOnSignOutCompletedCallback:Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {v1, v4}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return-void
.end method

.method public submitScore(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "submitScore, isSignedIn: false"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$7;

    invoke-direct {v2, p0, p1, p2}, Lcom/moba/unityplugin/SocialGooglePlayHelper$7;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "submitScore, Throwable: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public unlockAchievement(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->isSignedIn()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "unlockAchievement, isSignedIn: false"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$10;

    invoke-direct {v2, p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$10;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unlockAchievement, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
