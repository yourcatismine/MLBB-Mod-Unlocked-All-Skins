.class public final Lcom/muf/sdk/tiktok/TikTok;
.super Ljava/lang/Object;
.source "TikTok.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;,
        Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;
    }
.end annotation


# static fields
.field private static final AUTH_STATE:Ljava/lang/String; = "TikTok_Auth_Mobaplugin"

.field private static final REDIRECT_URL:Ljava/lang/String; = "mobilelegendstt://ttoauthresponse"

.field private static final SHARE_STATE:Ljava/lang/String; = "TikTok_Share_Mobaplugin"

.field private static final SP_KEY_CODE_VERIFIER:Ljava/lang/String; = "key_code_verifier"

.field private static final SP_TikTok:Ljava/lang/String; = "__TikTok__"

.field private static final TAG:Ljava/lang/String; = "TikTok"

.field private static mDebug:Z

.field private static mInstance:Lcom/muf/sdk/tiktok/TikTok;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mAuthApi:Lcom/tiktok/open/sdk/auth/AuthApi;

.field private mClientKey:Ljava/lang/String;

.field private mCurCodeVerifier:Ljava/lang/String;

.field private mIsInitialized:Z

.field private mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

.field private mShareApi:Lcom/tiktok/open/sdk/share/ShareApi;

.field private mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

.field private mSp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mIsInitialized:Z

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mAuthApi:Lcom/tiktok/open/sdk/auth/AuthApi;

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mClientKey:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareApi:Lcom/tiktok/open/sdk/share/ShareApi;

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mCurCodeVerifier:Ljava/lang/String;

    return-void
.end method

.method public static getFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".fileprovider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static getInstance()Lcom/muf/sdk/tiktok/TikTok;
    .locals 1

    sget-object v0, Lcom/muf/sdk/tiktok/TikTok;->mInstance:Lcom/muf/sdk/tiktok/TikTok;

    if-nez v0, :cond_0

    new-instance v0, Lcom/muf/sdk/tiktok/TikTok;

    invoke-direct {v0}, Lcom/muf/sdk/tiktok/TikTok;-><init>()V

    sput-object v0, Lcom/muf/sdk/tiktok/TikTok;->mInstance:Lcom/muf/sdk/tiktok/TikTok;

    :cond_0
    sget-object v0, Lcom/muf/sdk/tiktok/TikTok;->mInstance:Lcom/muf/sdk/tiktok/TikTok;

    return-object v0
.end method

.method private onFailed(ILjava/lang/String;I)V
    .locals 4

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    const-string v1, "TikTok"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;->onFailed(ILjava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p3

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onFailed, onShareFailed: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    iput-object v2, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    :cond_1
    iget-object p3, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    if-eqz p3, :cond_3

    :try_start_1
    invoke-interface {p3, p1, p2}, Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;->onFailed(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    sget-boolean p2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onFailed, onLoginFailed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    iput-object v2, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    :cond_3
    return-void
.end method

.method private onLoginFailed(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;->onFailed(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onFailed, onLoginFailed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TikTok"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    :cond_1
    return-void
.end method

.method private onLoginSucceeded(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0, p1}, Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;->onSucceeded(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onLoginSucceeded, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TikTok"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    :cond_1
    return-void
.end method

.method private onShareFailed(ILjava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;->onFailed(ILjava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onFailed, onShareFailed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TikTok"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    :cond_1
    return-void
.end method

.method private onShareSucceeded()V
    .locals 3

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;->onSucceeded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onShareSucceeded, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TikTok"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    :cond_1
    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    return-void
.end method


# virtual methods
.method public authorize(Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;)V
    .locals 7

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mLoginListener:Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;

    :try_start_0
    const-string/jumbo v2, "user.info.basic"

    iget-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mSp:Landroid/content/SharedPreferences;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    const-string v0, "__TikTok__"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mSp:Landroid/content/SharedPreferences;

    :cond_0
    sget-object p1, Lcom/tiktok/open/sdk/auth/utils/PKCEUtils;->INSTANCE:Lcom/tiktok/open/sdk/auth/utils/PKCEUtils;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/utils/PKCEUtils;->generateCodeVerifier()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mCurCodeVerifier:Ljava/lang/String;

    iget-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mSp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_code_verifier"

    iget-object v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mCurCodeVerifier:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v5, "TikTok_Auth_Mobaplugin"

    const-string v6, "en"

    new-instance p1, Lcom/tiktok/open/sdk/auth/AuthRequest;

    iget-object v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mClientKey:Ljava/lang/String;

    const-string v3, "mobilelegendstt://ttoauthresponse"

    iget-object v4, p0, Lcom/muf/sdk/tiktok/TikTok;->mCurCodeVerifier:Ljava/lang/String;

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/tiktok/open/sdk/auth/AuthRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mAuthApi:Lcom/tiktok/open/sdk/auth/AuthApi;

    sget-object v1, Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;->TikTokApp:Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;

    invoke-virtual {v0, p1, v1}, Lcom/tiktok/open/sdk/auth/AuthApi;->authorize(Lcom/tiktok/open/sdk/auth/AuthRequest;Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "authorize, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TikTok"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public getCodeVerifier()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mCurCodeVerifier:Ljava/lang/String;

    return-object v0
.end method

.method public getFileUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/muf/sdk/tiktok/TikTok;->getFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    const-string v1, "com.zhiliaoapp.musically"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    const-string v1, "com.ss.android.ugc.trill"

    invoke-virtual {v0, v1, p1, v2}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRedirectUri()Ljava/lang/String;
    .locals 1

    const-string v0, "mobilelegendstt://ttoauthresponse"

    return-object v0
.end method

.method public handleAuthResponse(Landroid/content/Intent;)V
    .locals 6

    const-string v0, "TikTok"

    if-nez p1, :cond_0

    const/16 p1, -0x7531

    const-string v0, "Handle auth response Intent is null"

    invoke-direct {p0, p1, v0}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mAuthApi:Lcom/tiktok/open/sdk/auth/AuthApi;

    const-string v2, "mobilelegendstt://ttoauthresponse"

    invoke-virtual {v1, p1, v2}, Lcom/tiktok/open/sdk/auth/AuthApi;->getAuthResponseFromIntent(Landroid/content/Intent;Ljava/lang/String;)Lcom/tiktok/open/sdk/auth/AuthResponse;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "Handle auth response is null"

    const/16 v1, -0x7532

    invoke-direct {p0, v1, p1}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V

    return-void

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleAuthResponse state:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "TikTok_Auth_Mobaplugin"

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "handleAuthResponse errorCode:"

    const-string v3, " errorMsg:"

    if-nez v1, :cond_3

    :try_start_1
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorMsg()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_2

    invoke-direct {p0, v1, v4}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Handle auth response state is not equal AUTH_STATE, errorCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, -0x7533

    invoke-direct {p0, v1, p1}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V

    :goto_0
    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getAuthCode()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "handleAuthResponse code:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-direct {p0, v1}, Lcom/muf/sdk/tiktok/TikTok;->onLoginSucceeded(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthResponse;->getErrorMsg()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v1, p1}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleAuthResponse, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Handle auth response Exception:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, -0x7534

    invoke-direct {p0, v0, p1}, Lcom/muf/sdk/tiktok/TikTok;->onLoginFailed(ILjava/lang/String;)V

    :goto_1
    return-void
.end method

.method public handleShare(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "TikTok"

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareApi:Lcom/tiktok/open/sdk/share/ShareApi;

    invoke-virtual {v1, p1}, Lcom/tiktok/open/sdk/share/ShareApi;->getShareResponseFromIntent(Landroid/content/Intent;)Lcom/tiktok/open/sdk/share/ShareResponse;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleShare state:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareResponse;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareResponse;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct {p0}, Lcom/muf/sdk/tiktok/TikTok;->onShareSucceeded()V

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareResponse;->getErrorCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareResponse;->getErrorMsg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareResponse;->getSubErrorCode()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, v1, v2, p1}, Lcom/muf/sdk/tiktok/TikTok;->onShareFailed(ILjava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleShare, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method

.method public init(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mIsInitialized:Z

    const-string v1, "TikTok"

    if-eqz v0, :cond_1

    sget-boolean p1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p1, :cond_0

    const-string p1, "init, initialized"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean p1, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p1, :cond_2

    const-string p1, "init, clientKey is null or empty"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    iput-object p2, p0, Lcom/muf/sdk/tiktok/TikTok;->mClientKey:Ljava/lang/String;

    :try_start_0
    iput-object p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    new-instance p2, Lcom/tiktok/open/sdk/auth/AuthApi;

    invoke-direct {p2, p1}, Lcom/tiktok/open/sdk/auth/AuthApi;-><init>(Landroid/app/Activity;)V

    iput-object p2, p0, Lcom/muf/sdk/tiktok/TikTok;->mAuthApi:Lcom/tiktok/open/sdk/auth/AuthApi;

    new-instance p2, Lcom/tiktok/open/sdk/share/ShareApi;

    invoke-direct {p2, p1}, Lcom/tiktok/open/sdk/share/ShareApi;-><init>(Landroid/app/Activity;)V

    iput-object p2, p0, Lcom/muf/sdk/tiktok/TikTok;->mShareApi:Lcom/tiktok/open/sdk/share/ShareApi;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/muf/sdk/tiktok/TikTok;->mIsInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "init, Throwable: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method

.method public isAppInstalled()Z
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->INSTANCE:Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;

    iget-object v1, p0, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->isTikTokAppInstalled(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isAppSupportShare()Z
    .locals 1

    invoke-virtual {p0}, Lcom/muf/sdk/tiktok/TikTok;->isAppInstalled()Z

    move-result v0

    return v0
.end method

.method public share(Ljava/lang/String;Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;)V
    .locals 28

    move-object/from16 v1, p0

    const-string v2, ""

    const-string v3, "hashTags"

    const-string v0, "extra"

    const-string v4, "anchorSourceType"

    move-object/from16 v5, p2

    iput-object v5, v1, Lcom/muf/sdk/tiktok/TikTok;->mShareListener:Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;

    iget-boolean v5, v1, Lcom/muf/sdk/tiktok/TikTok;->mIsInitialized:Z

    const/16 v6, 0x4e21

    const/4 v7, -0x1

    const-string v8, "TikTok"

    if-nez v5, :cond_1

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v0, :cond_0

    const-string/jumbo v0, "share, not initialized"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "not initialized"

    invoke-direct {v1, v7, v0, v6}, Lcom/muf/sdk/tiktok/TikTok;->onShareFailed(ILjava/lang/String;I)V

    return-void

    :cond_1
    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "share, parametersJson is null or empty"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const-string v0, "parametersJson is null or empty"

    invoke-direct {v1, v7, v0, v6}, Lcom/muf/sdk/tiktok/TikTok;->onShareFailed(ILjava/lang/String;I)V

    return-void

    :cond_3
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    move-object/from16 v9, p1

    invoke-direct {v5, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    const-string/jumbo v9, "shareType"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string/jumbo v10, "sharePaths"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const-string v12, ";"

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_e

    if-nez v9, :cond_4

    sget-object v10, Lcom/tiktok/open/sdk/share/MediaType;->IMAGE:Lcom/tiktok/open/sdk/share/MediaType;

    goto :goto_1

    :cond_4
    sget-object v10, Lcom/tiktok/open/sdk/share/MediaType;->VIDEO:Lcom/tiktok/open/sdk/share/MediaType;

    :goto_1
    new-instance v14, Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-direct {v14, v10, v11}, Lcom/tiktok/open/sdk/share/model/MediaContent;-><init>(Lcom/tiktok/open/sdk/share/MediaType;Ljava/util/ArrayList;)V

    sget-object v15, Lcom/tiktok/open/sdk/share/Format;->DEFAULT:Lcom/tiktok/open/sdk/share/Format;

    const-string v17, "com.muf.sdk.tiktok.TikTokEntryActivity"

    const-string v18, "TikTok_Share_Mobaplugin"

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v11, 0x0

    const/4 v12, 0x0

    :try_start_2
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v13, Lcom/tiktok/open/sdk/share/model/Anchor;

    invoke-direct {v13, v11, v12, v12, v4}, Lcom/tiktok/open/sdk/share/model/Anchor;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    new-instance v4, Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    invoke-direct {v4}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v4, v12

    goto :goto_4

    :cond_5
    move-object v4, v12

    move-object v13, v4

    :goto_2
    :try_start_4
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object/from16 v22, v0

    goto :goto_3

    :cond_6
    move-object/from16 v22, v12

    :goto_3
    move-object/from16 v21, v13

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v4, v12

    move-object v13, v4

    :goto_4
    :try_start_5
    sget-boolean v16, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v16, :cond_7

    new-instance v11, Ljava/lang/StringBuilder;

    const-string/jumbo v12, "share, add anchor, Throwable: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_7
    move-object/from16 v21, v13

    const/16 v22, 0x0

    :goto_5
    :try_start_6
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_6
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v0, v5, :cond_8

    goto :goto_7

    :cond_8
    invoke-virtual {v3, v0, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :catchall_3
    move-exception v0

    :try_start_7
    sget-boolean v2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "share, add hashTags, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_7
    if-nez v21, :cond_c

    invoke-static/range {v22 .. v22}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b

    goto :goto_8

    :cond_b
    move-object/from16 v19, v4

    goto :goto_a

    :cond_c
    :goto_8
    new-instance v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    if-nez v9, :cond_d

    const/4 v11, 0x1

    goto :goto_9

    :cond_d
    const/4 v11, 0x0

    :goto_9
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v26

    sget-object v27, Lcom/tiktok/open/sdk/share/model/LandOption;->DEFAULT:Lcom/tiktok/open/sdk/share/model/LandOption;

    move-object/from16 v19, v0

    move-object/from16 v20, v10

    invoke-direct/range {v19 .. v27}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;-><init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)V

    move-object/from16 v19, v0

    :goto_a
    new-instance v0, Lcom/tiktok/open/sdk/share/ShareRequest;

    iget-object v13, v1, Lcom/muf/sdk/tiktok/TikTok;->mClientKey:Ljava/lang/String;

    iget-object v2, v1, Lcom/muf/sdk/tiktok/TikTok;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v16

    const/16 v20, 0x0

    move-object v12, v0

    invoke-direct/range {v12 .. v20}, Lcom/tiktok/open/sdk/share/ShareRequest;-><init>(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)V

    iget-object v2, v1, Lcom/muf/sdk/tiktok/TikTok;->mShareApi:Lcom/tiktok/open/sdk/share/ShareApi;

    invoke-virtual {v2, v0}, Lcom/tiktok/open/sdk/share/ShareApi;->share(Lcom/tiktok/open/sdk/share/ShareRequest;)Lcom/tiktok/open/sdk/share/model/LaunchResult;

    return-void

    :cond_e
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/muf/sdk/tiktok/TikTok;->getFileUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto/16 :goto_0

    :catchall_4
    move-exception v0

    sget-boolean v2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v2, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "share, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v7, v0, v6}, Lcom/muf/sdk/tiktok/TikTok;->onShareFailed(ILjava/lang/String;I)V

    return-void

    :catchall_5
    move-exception v0

    sget-boolean v2, Lcom/muf/sdk/tiktok/TikTok;->mDebug:Z

    if-eqz v2, :cond_10

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "share, parameters Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parameters Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v7, v0, v6}, Lcom/muf/sdk/tiktok/TikTok;->onShareFailed(ILjava/lang/String;I)V

    return-void
.end method
