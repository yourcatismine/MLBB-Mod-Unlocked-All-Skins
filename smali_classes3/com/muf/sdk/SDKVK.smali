.class public Lcom/muf/sdk/SDKVK;
.super Ljava/lang/Object;
.source "SDKVK.java"


# static fields
.field private static PENDING_ACTION_LOGIN_FAILED:I = 0x0

.field private static PENDING_ACTION_LOGIN_SUCCESS:I = 0x0

.field private static final TAG:Ljava/lang/String; = "SDKVK"

.field private static final sMyScope:[Lcom/vk/api/sdk/auth/VKScope;


# instance fields
.field private mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

.field protected mAdapter:Lcom/muf/sdk/SDKVK;

.field protected mContext:Landroid/content/Context;

.field private mDebug:Z

.field private mDictinaryData:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mFriendRequestListener:Lcom/vk/api/sdk/VKApiCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/vk/api/sdk/VKApiCallback<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private mGameObjectName:Ljava/lang/String;

.field private mIsGamePaused:Z

.field private mIsInited:Z

.field private mIsLoginSuccess:Z

.field private final mLoginRequestListener:Lcom/vk/api/sdk/VKApiCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/vk/api/sdk/VKApiCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingAction:I

.field private final mSendMessageListener:Lcom/vk/api/sdk/VKApiCallback;

.field private mSendMessageParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final mShareDialogListener:Lcom/vk/api/sdk/VKApiCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/vk/api/sdk/VKApiCallback<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mShareDictionary:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mVKAuthCallback:Lcom/vk/api/sdk/auth/VKAuthCallback;

.field private final mVkAccessTokenTracker:Lcom/vk/api/sdk/VKTokenExpiredHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/vk/api/sdk/auth/VKScope;

    const/4 v1, 0x0

    sget-object v2, Lcom/vk/api/sdk/auth/VKScope;->FRIENDS:Lcom/vk/api/sdk/auth/VKScope;

    aput-object v2, v0, v1

    sget-object v1, Lcom/vk/api/sdk/auth/VKScope;->WALL:Lcom/vk/api/sdk/auth/VKScope;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/vk/api/sdk/auth/VKScope;->PHOTOS:Lcom/vk/api/sdk/auth/VKScope;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    const/4 v1, 0x3

    sget-object v4, Lcom/vk/api/sdk/auth/VKScope;->DOCS:Lcom/vk/api/sdk/auth/VKScope;

    aput-object v4, v0, v1

    sput-object v0, Lcom/muf/sdk/SDKVK;->sMyScope:[Lcom/vk/api/sdk/auth/VKScope;

    sput v2, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_SUCCESS:I

    sput v3, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_FAILED:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    iput-object v1, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, p0, Lcom/muf/sdk/SDKVK;->mDictinaryData:Ljava/util/Hashtable;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsLoginSuccess:Z

    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsGamePaused:Z

    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsInited:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    new-instance v0, Lcom/muf/sdk/SDKVK$1;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$1;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mVKAuthCallback:Lcom/vk/api/sdk/auth/VKAuthCallback;

    new-instance v0, Lcom/muf/sdk/SDKVK$2;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$2;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mVkAccessTokenTracker:Lcom/vk/api/sdk/VKTokenExpiredHandler;

    new-instance v0, Lcom/muf/sdk/SDKVK$3;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$3;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mLoginRequestListener:Lcom/vk/api/sdk/VKApiCallback;

    new-instance v0, Lcom/muf/sdk/SDKVK$4;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$4;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mShareDialogListener:Lcom/vk/api/sdk/VKApiCallback;

    new-instance v0, Lcom/muf/sdk/SDKVK$5;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$5;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mFriendRequestListener:Lcom/vk/api/sdk/VKApiCallback;

    new-instance v0, Lcom/muf/sdk/SDKVK$6;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$6;-><init>(Lcom/muf/sdk/SDKVK;)V

    iput-object v0, p0, Lcom/muf/sdk/SDKVK;->mSendMessageListener:Lcom/vk/api/sdk/VKApiCallback;

    iput-object p1, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    iput-object p0, p0, Lcom/muf/sdk/SDKVK;->mAdapter:Lcom/muf/sdk/SDKVK;

    return-void
.end method

.method private VKGetFriendListFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_GetFriendListFailed"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private VKGetFriendListSuccess(Lorg/json/JSONObject;)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_GetFriendListSuccess"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private VKShareCanceled()V
    .locals 3

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_ShareCanceled"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private VKShareFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_ShareFailed"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private VKShareSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_ShareSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$0(Lcom/muf/sdk/SDKVK;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    return p0
.end method

.method static synthetic access$1(Lcom/muf/sdk/SDKVK;Lcom/vk/api/sdk/auth/VKAccessToken;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    return-void
.end method

.method static synthetic access$10(Lcom/muf/sdk/SDKVK;Ljava/lang/Exception;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->parseErrorMessage(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$11(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->VKShareFailed(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->VKShareSuccess()V

    return-void
.end method

.method static synthetic access$13(Lcom/muf/sdk/SDKVK;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->VKGetFriendListSuccess(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$14(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->VKGetFriendListFailed(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$15(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->onSendMessageSuccess()V

    return-void
.end method

.method static synthetic access$16(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->onSendMessageFailed(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKTokenExpiredHandler;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mVkAccessTokenTracker:Lcom/vk/api/sdk/VKTokenExpiredHandler;

    return-object p0
.end method

.method static synthetic access$18()[Lcom/vk/api/sdk/auth/VKScope;
    .locals 1

    sget-object v0, Lcom/muf/sdk/SDKVK;->sMyScope:[Lcom/vk/api/sdk/auth/VKScope;

    return-object v0
.end method

.method static synthetic access$19(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKApiCallback;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mLoginRequestListener:Lcom/vk/api/sdk/VKApiCallback;

    return-object p0
.end method

.method static synthetic access$2(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->getUserInformation()V

    return-void
.end method

.method static synthetic access$20(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKApiCallback;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mShareDialogListener:Lcom/vk/api/sdk/VKApiCallback;

    return-object p0
.end method

.method static synthetic access$21(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKApiCallback;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mFriendRequestListener:Lcom/vk/api/sdk/VKApiCallback;

    return-object p0
.end method

.method static synthetic access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mDictinaryData:Ljava/util/Hashtable;

    return-object p0
.end method

.method static synthetic access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$5(Lcom/muf/sdk/SDKVK;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$6(Lcom/muf/sdk/SDKVK;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/muf/sdk/SDKVK;->mIsLoginSuccess:Z

    return-void
.end method

.method static synthetic access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    return-object p0
.end method

.method static synthetic access$8(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->sendLoginSuccess()V

    return-void
.end method

.method static synthetic access$9(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/SDKVK;->sendLoginFailed(Ljava/lang/String;)V

    return-void
.end method

.method private getPhoto()Landroid/graphics/Bitmap;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getUserInformation()V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "SDKVK"

    const-string v1, "getUserInformation, error: currentToken is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/muf/sdk/SDKVK$9;

    invoke-direct {v1, p0}, Lcom/muf/sdk/SDKVK$9;-><init>(Lcom/muf/sdk/SDKVK;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private isLoggedIn()Z
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Lcom/vk/api/sdk/auth/VKAccessToken;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private onSendMessageFailed(Ljava/lang/String;)V
    .locals 4

    const-string v0, "SDKVK"

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    const-string/jumbo v2, "result"

    const-string v3, "false"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    const-string v2, "msg"

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-boolean v1, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSendMessageFailed, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const-string p1, ""

    :goto_0
    iget-boolean v1, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSendMessageFailed, msg: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_OnSendMessage"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private onSendMessageSuccess()V
    .locals 5

    const-string v0, "SDKVK"

    const-string v1, ""

    iget-object v2, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    const-string/jumbo v3, "result"

    const-string/jumbo v4, "true"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    const-string v3, "msg"

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    iget-boolean v3, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onSendMessageSuccess, error: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    iget-boolean v2, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSendMessageSuccess, msg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v2, "__VK_OnSendMessage"

    invoke-static {v0, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private parseErrorMessage(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 4

    :try_start_0
    instance-of v0, p1, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;

    if-eqz v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v1, p1

    check-cast v1, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;

    const-string v2, "code"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getCode()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "detailMessage"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getDetailMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "extra"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getExtra()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "executeErrors"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getExecuteErrors()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "errorMsg"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getErrorMsg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "subcode"

    invoke-virtual {v1}, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;->getSubcode()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-boolean v1, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "parseErrorMessage, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKVK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private sendLoginFailed(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsGamePaused:Z

    if-eqz v0, :cond_0

    sget p1, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_SUCCESS:I

    iput p1, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    return-void

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_LoginFailed"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private sendLoginSuccess()V
    .locals 3

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsGamePaused:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_SUCCESS:I

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    return-void

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__VK_LoginSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public SendMessage(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public Share(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iput-object p1, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lcom/muf/sdk/SDKVK$10;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK$10;-><init>(Lcom/muf/sdk/SDKVK;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public VKGetFriendList()V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mAccessToken:Lcom/vk/api/sdk/auth/VKAccessToken;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/muf/sdk/SDKVK$11;

    invoke-direct {v1, p0}, Lcom/muf/sdk/SDKVK$11;-><init>(Lcom/muf/sdk/SDKVK;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public configDeveloperInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsInited:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configDeveloperInfo, appId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", appSecret: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", apiVer: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SDKVK"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/muf/sdk/SDKVK;->mIsInited:Z

    iget-object p1, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance p2, Lcom/muf/sdk/SDKVK$7;

    invoke-direct {p2, p0}, Lcom/muf/sdk/SDKVK$7;-><init>(Lcom/muf/sdk/SDKVK;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mDictinaryData:Ljava/util/Hashtable;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mDictinaryData:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public login()V
    .locals 2

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsLoginSuccess:Z

    const-string v1, "SDKVK"

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "login, is login, sendLoginSuccess"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->sendLoginSuccess()V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->isLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v0, :cond_2

    const-string v0, "login, is login, getUserInformation"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->getUserInformation()V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/muf/sdk/SDKVK$8;

    invoke-direct {v1, p0}, Lcom/muf/sdk/SDKVK$8;-><init>(Lcom/muf/sdk/SDKVK;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public logout()V
    .locals 4

    const-string v0, "SDKVK"

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mDictinaryData:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->clear()V

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v1, p0, Lcom/muf/sdk/SDKVK;->mSendMessageParameters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/muf/sdk/SDKVK;->mIsLoginSuccess:Z

    :try_start_0
    invoke-static {}, Lcom/vk/api/sdk/VK;->logout()V

    iget-boolean v1, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v1, :cond_0

    const-string v1, "logout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-boolean v2, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "logout, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK;->mVKAuthCallback:Lcom/vk/api/sdk/auth/VKAuthCallback;

    invoke-static {p1, p2, p3, v0}, Lcom/vk/api/sdk/VK;->onActivityResult(IILandroid/content/Intent;Lcom/vk/api/sdk/auth/VKAuthCallback;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-boolean p2, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onActivityResult, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SDKVK"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public onPause()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsGamePaused:Z

    return-void
.end method

.method public onResume()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/muf/sdk/SDKVK;->mIsGamePaused:Z

    sget v1, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_SUCCESS:I

    iget v2, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    if-ne v1, v2, :cond_0

    invoke-direct {p0}, Lcom/muf/sdk/SDKVK;->sendLoginSuccess()V

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    :cond_0
    sget v1, Lcom/muf/sdk/SDKVK;->PENDING_ACTION_LOGIN_FAILED:I

    iget v2, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I

    if-ne v1, v2, :cond_1

    const-string v1, "onResume"

    invoke-direct {p0, v1}, Lcom/muf/sdk/SDKVK;->sendLoginFailed(Ljava/lang/String;)V

    iput v0, p0, Lcom/muf/sdk/SDKVK;->mPendingAction:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/muf/sdk/SDKVK;->mDebug:Z

    return-void
.end method

.method public setGameObjectName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK;->mGameObjectName:Ljava/lang/String;

    return-void
.end method
