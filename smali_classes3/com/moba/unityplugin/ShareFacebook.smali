.class public Lcom/moba/unityplugin/ShareFacebook;
.super Ljava/lang/Object;
.source "ShareFacebook.java"


# static fields
.field static final ERROR_CODE_ACCESSTOKEN:I = 0x3

.field static final ERROR_CODE_CANCEL:I = 0x2

.field static final ERROR_CODE_UNKOWN_EXCEPTION:I = 0x1

.field static final LOGIN_TYPE_LIVE_PUBLISH:I = 0x3

.field static final LOGIN_TYPE_READ:I = 0x1

.field static final LOGIN_TYPE_WRITE:I = 0x2

.field private static PENDING_ACTION_LOGIN_FAILED:I = 0x1

.field private static PENDING_ACTION_LOGIN_SUCCESS:I = 0x1

.field static final SHARE_NORMAL_ERROR:I = 0x3ff

.field static final SHARE_NO_NATIVE_FACEBOOK:I = 0x400

.field static final SHARE_TYPE_LOCAL_IMAGE:I = 0x3

.field static final SHARE_TYPE_ONLINE_IMAGE:I = 0x1

.field static final SHARE_TYPE_VIDEO:I = 0x2

.field static final TAG:Ljava/lang/String; = "ShareFacebook"


# instance fields
.field private PictureParams:Ljava/lang/String;

.field private mAccessTokenTracker:Lcom/facebook/AccessTokenTracker;

.field protected mAdapter:Lcom/moba/unityplugin/ShareFacebook;

.field private mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

.field private mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

.field private mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

.field private mAppInviteDialogResultCallback:Lcom/facebook/FacebookCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/facebook/FacebookCallback<",
            "Lcom/facebook/share/widget/AppInviteDialog$Result;",
            ">;"
        }
    .end annotation
.end field

.field private mAppInviteDialogResultCallbackAsk:Lcom/facebook/FacebookCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/facebook/FacebookCallback<",
            "Lcom/facebook/share/widget/AppInviteDialog$Result;",
            ">;"
        }
    .end annotation
.end field

.field protected mAppKey:Ljava/lang/String;

.field protected mAppSecret:Ljava/lang/String;

.field private mCallbackManager:Lcom/facebook/CallbackManager;

.field protected mContext:Landroid/content/Context;

.field private mCurrentLoginType:I

.field private mDictinaryData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mErrorMessage:Ljava/lang/String;

.field private mGameObjectName:Ljava/lang/String;

.field private mGameRequestDialog:Lcom/facebook/share/widget/GameRequestDialog;

.field private mGraphRequest:Lcom/facebook/GraphRequest;

.field private mGraphRequestCallback:Lcom/facebook/GraphRequest$Callback;

.field private mGraphRequestCallbackGetUserInformation:Lcom/facebook/GraphRequest$Callback;

.field private mGraphRequestCallbackShareSilence:Lcom/facebook/GraphRequest$Callback;

.field private mGraphRequestGetUserInformation:Lcom/facebook/GraphRequest;

.field private mGraphRequestShareSilence:Lcom/facebook/GraphRequest;

.field private mHandler:Landroid/os/Handler;

.field private mIsGamePaused:Z

.field private mIsGettingUserInformation:Z

.field private mIsInited:Z

.field private mLiveEventData:Lcom/moba/unityplugin/FbEventData;

.field private mLoginResultCallback:Lcom/facebook/FacebookCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/facebook/FacebookCallback<",
            "Lcom/facebook/login/LoginResult;",
            ">;"
        }
    .end annotation
.end field

.field private mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

.field private mMessageDialogResultCallback:Lcom/facebook/FacebookCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/facebook/FacebookCallback<",
            "Lcom/facebook/share/Sharer$Result;",
            ">;"
        }
    .end annotation
.end field

.field private mMessageDictionary:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingAction:I

.field protected mPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mProfileTracker:Lcom/facebook/ProfileTracker;

.field private mShareDialog:Lcom/facebook/share/widget/ShareDialog;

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

.field private mShareResultCallback:Lcom/facebook/FacebookCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/facebook/FacebookCallback<",
            "Lcom/facebook/share/Sharer$Result;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/ShareFacebook;->mDictinaryData:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLiveEventData(Lcom/moba/unityplugin/ShareFacebook;)Lcom/moba/unityplugin/FbEventData;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsGettingUserInformation(Lcom/moba/unityplugin/ShareFacebook;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookAskHelpFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookAskHelpFailed(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookAskHelpSuccess(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->FacebookAskHelpSuccess()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookInviteFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookInviteFailed(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookInviteSuccess(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->FacebookInviteSuccess()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookShareFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mFacebookShareSuccess(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareSuccess()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateLiveEvent(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->createLiveEvent()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgraphRequestFailed(Lcom/moba/unityplugin/ShareFacebook;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/ShareFacebook;->graphRequestFailed(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgraphRequestSuccess(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->graphRequestSuccess(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestLiveEventDatas(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->requestLiveEventDatas()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshareContent(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->shareContent()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mDictinaryData:Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    iput-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGamePaused:Z

    const/4 v2, 0x1

    iput v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameRequestDialog:Lcom/facebook/share/widget/GameRequestDialog;

    iput v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    iput-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsInited:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mErrorMessage:Ljava/lang/String;

    new-instance v1, Lcom/moba/unityplugin/FbEventData;

    invoke-direct {v1}, Lcom/moba/unityplugin/FbEventData;-><init>()V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mProfileTracker:Lcom/facebook/ProfileTracker;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$2;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mLoginResultCallback:Lcom/facebook/FacebookCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestGetUserInformation:Lcom/facebook/GraphRequest;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$3;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$3;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallbackGetUserInformation:Lcom/facebook/GraphRequest$Callback;

    const-string v1, "pictrue.width(160).height(160)"

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->PictureParams:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequest:Lcom/facebook/GraphRequest;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$9;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$9;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallback:Lcom/facebook/GraphRequest$Callback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$11;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$11;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogResultCallback:Lcom/facebook/FacebookCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestShareSilence:Lcom/facebook/GraphRequest;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$12;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$12;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallbackShareSilence:Lcom/facebook/GraphRequest$Callback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$13;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$13;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareResultCallback:Lcom/facebook/FacebookCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$15;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareFacebook$15;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogResultCallbackAsk:Lcom/facebook/FacebookCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

    new-instance v0, Lcom/moba/unityplugin/ShareFacebook$16;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/ShareFacebook$16;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialogResultCallback:Lcom/facebook/FacebookCallback;

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    iput-object p0, p0, Lcom/moba/unityplugin/ShareFacebook;->mAdapter:Lcom/moba/unityplugin/ShareFacebook;

    return-void
.end method

.method private FacebookAskHelpFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FacebookAskHelpFailed, errorMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_AskHelpFailed"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private FacebookAskHelpSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ShareFacebook"

    const-string v1, "FacebookAskHelpSuccess"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_AskHelpSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private FacebookInviteFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FacebookInviteFailed, errorMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_InviteFailed"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private FacebookInviteSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ShareFacebook"

    const-string v1, "FacebookInviteSuccess"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_InviteSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private FacebookShareFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FacebookShareFailed, errorMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_ShareFailed"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private FacebookShareSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ShareFacebook"

    const-string v1, "FacebookShareSuccess"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_ShareSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private buildShareLinkContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/ShareLinkContent;
    .locals 1

    const-string p2, "ShareFacebook"

    const-string p3, "buildShareLinkContent, error: "

    :try_start_0
    new-instance p4, Lcom/facebook/share/model/ShareLinkContent$Builder;

    invoke-direct {p4}, Lcom/facebook/share/model/ShareLinkContent$Builder;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_0

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p4, p1}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setContentUrl(Landroid/net/Uri;)Lcom/facebook/share/model/ShareContent$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-virtual {p4}, Lcom/facebook/share/model/ShareLinkContent$Builder;->build()Lcom/facebook/share/model/ShareLinkContent;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p4

    if-eqz p4, :cond_1

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private buildSharePhotoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/SharePhotoContent;
    .locals 0

    :try_start_0
    new-instance p2, Lcom/facebook/share/model/SharePhotoContent$Builder;

    invoke-direct {p2}, Lcom/facebook/share/model/SharePhotoContent$Builder;-><init>()V

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    new-instance p3, Lcom/facebook/share/model/SharePhoto$Builder;

    invoke-direct {p3}, Lcom/facebook/share/model/SharePhoto$Builder;-><init>()V

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Lcom/facebook/share/model/SharePhoto$Builder;->setUserGenerated(Z)Lcom/facebook/share/model/SharePhoto$Builder;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/facebook/share/model/SharePhoto$Builder;->setBitmap(Landroid/graphics/Bitmap;)Lcom/facebook/share/model/SharePhoto$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/facebook/share/model/SharePhoto$Builder;->build()Lcom/facebook/share/model/SharePhoto;

    move-result-object p1

    new-instance p3, Lcom/moba/unityplugin/ShareFacebook$14;

    invoke-direct {p3, p0, p1}, Lcom/moba/unityplugin/ShareFacebook$14;-><init>(Lcom/moba/unityplugin/ShareFacebook;Lcom/facebook/share/model/SharePhoto;)V

    invoke-virtual {p2, p3}, Lcom/facebook/share/model/SharePhotoContent$Builder;->setPhotos(Ljava/util/List;)Lcom/facebook/share/model/SharePhotoContent$Builder;

    invoke-virtual {p2}, Lcom/facebook/share/model/SharePhotoContent$Builder;->build()Lcom/facebook/share/model/SharePhotoContent;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buildSharePhotoContent, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShareFacebook"

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private buildShareVideoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/ShareVideoContent;
    .locals 2

    const-string p2, "ShareFacebook"

    const-string p3, "buildShareVideoContent, error: "

    const-string p4, "file://"

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance p4, Lcom/facebook/share/model/ShareVideo$Builder;

    invoke-direct {p4}, Lcom/facebook/share/model/ShareVideo$Builder;-><init>()V

    invoke-virtual {p4, p1}, Lcom/facebook/share/model/ShareVideo$Builder;->setLocalUrl(Landroid/net/Uri;)Lcom/facebook/share/model/ShareVideo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/facebook/share/model/ShareVideo$Builder;->build()Lcom/facebook/share/model/ShareVideo;

    move-result-object p1

    new-instance p4, Lcom/facebook/share/model/ShareVideoContent$Builder;

    invoke-direct {p4}, Lcom/facebook/share/model/ShareVideoContent$Builder;-><init>()V

    invoke-virtual {p4, p1}, Lcom/facebook/share/model/ShareVideoContent$Builder;->setVideo(Lcom/facebook/share/model/ShareVideo;)Lcom/facebook/share/model/ShareVideoContent$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/facebook/share/model/ShareVideoContent$Builder;->build()Lcom/facebook/share/model/ShareVideoContent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p4

    if-eqz p4, :cond_0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p4

    if-eqz p4, :cond_0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method private createLiveEvent()V
    .locals 10

    const-string v0, "ShareFacebook"

    const-string v1, "/"

    const-string v2, "createLiveEvent, userID: "

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "createLiveEvent, error: currentAccessToken is null"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v1, "ERROR_NO_ACCOUNT"

    invoke-static {v3, v1}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {v5}, Lcom/facebook/AccessToken;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    const-string v2, "privacy"

    const-string/jumbo v6, "{\"value\":\"EVERYONE\"}"

    invoke-virtual {v7, v2, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "description"

    const-string/jumbo v6, "title"

    invoke-static {v6}, Lcom/moba/unityplugin/FacebookManager;->GetEventDataValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v2, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/facebook/GraphRequest;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/live_videos"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/facebook/HttpMethod;->POST:Lcom/facebook/HttpMethod;

    new-instance v9, Lcom/moba/unityplugin/ShareFacebook$5;

    invoke-direct {v9, p0}, Lcom/moba/unityplugin/ShareFacebook$5;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    invoke-virtual {v2}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "createLiveEvent, error: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ERROR_CONNECT_FAILED|"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    :goto_0
    return-void
.end method

.method private gameRequestFailed(ILjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p2, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameRequestFailed, errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", errorMessage: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareFacebook"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v0, "__FB_GameRequestFailed"

    invoke-static {p1, v0, p2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private gameRequestSuccess(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameRequestSuccess, requestResult: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_GameRequestSuccess"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private graphRequestFailed(ILjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p2, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "graphRequestFailed, errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", errorMessage: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareFacebook"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v0, "__FB_GraphRequestFailed"

    invoke-static {p1, v0, p2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private graphRequestSuccess(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "graphRequestSuccess, requestResult: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_GraphRequestSuccess"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .locals 3

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->isLoggedIn()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/AccessToken;->getPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hasPublishPermission, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareFacebook"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return v1
.end method

.method private hasToken()Z
    .locals 4

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->isLoggedIn()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/AccessToken;->isExpired()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v1, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hasToken, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ShareFacebook"

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v1
.end method

.method private isLoggedIn()Z
    .locals 2

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Lcom/facebook/AccessToken;->isExpired()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private static join([Ljava/lang/Object;CII)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sub-int v1, p3, p2

    if-gtz v1, :cond_1

    return-object v0

    :cond_1
    aget-object v0, p0, p2

    if-nez v0, :cond_2

    const/16 v0, 0x10

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1

    mul-int v1, v1, v0

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    move v1, p2

    :goto_1
    if-ge v1, p3, :cond_5

    if-le v1, p2, :cond_3

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_3
    aget-object v2, p0, v1

    if-eqz v2, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private requestLiveEventDatas()V
    .locals 11

    const-string v0, "ShareFacebook"

    const-string v1, "requestLiveEventDatas, userID: "

    const-string v2, "/"

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    invoke-virtual {v3}, Lcom/moba/unityplugin/FbEventData;->getId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v6

    if-nez v6, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "requestLiveEventDatas, error: currentAccessToken is null"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v1, "ERROR_NO_ACCOUNT"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {v6}, Lcom/facebook/AccessToken;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v1, Lcom/facebook/GraphRequest;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    sget-object v9, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    new-instance v10, Lcom/moba/unityplugin/ShareFacebook$6;

    invoke-direct {v10, p0}, Lcom/moba/unityplugin/ShareFacebook$6;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    invoke-virtual {v1}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "requestLiveEventDatas, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private shareContent()V
    .locals 11

    const-string/jumbo v0, "url"

    const-string v1, "description"

    const-string v2, "link"

    const-string/jumbo v3, "title"

    const-string/jumbo v4, "shareContent, isForceShowDialog, error: "

    const-string/jumbo v5, "shareContent, isSilence, error: "

    const-string/jumbo v6, "shareContent, shareType, error: "

    iget-object v7, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    const-string v8, "ShareFacebook"

    if-nez v7, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "shareContent, error: ShareDictionary is empty"

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v0, "Nothing to share"

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    return-void

    :cond_1
    :try_start_0
    invoke-virtual {v7, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-string v9, ""

    if-eqz v7, :cond_2

    :try_start_1
    iget-object v7, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_0

    :cond_2
    move-object v3, v9

    :goto_0
    iget-object v7, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v7, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v7, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v7, v2

    goto :goto_1

    :cond_3
    move-object v7, v9

    :goto_1
    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    move-object v10, v1

    goto :goto_2

    :cond_4
    move-object v10, v9

    :goto_2
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :cond_5
    move-object v2, v9

    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    const-string/jumbo v9, "shareType"

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v6, v1

    goto :goto_3

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v9

    if-eqz v9, :cond_6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    :try_start_4
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    const-string v9, "isSilence"

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v9

    if-eqz v9, :cond_7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :cond_7
    :goto_4
    :try_start_6
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    const-string v5, "isForceShowDialog"

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v1

    :try_start_7
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    const/4 v1, 0x1

    :goto_5
    if-nez v0, :cond_9

    if-nez v1, :cond_a

    :cond_9
    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->hasToken()Z

    move-result v0

    if-eqz v0, :cond_a

    move-object v1, p0

    move-object v4, v7

    move-object v5, v10

    invoke-direct/range {v1 .. v6}, Lcom/moba/unityplugin/ShareFacebook;->shareSilence(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_a
    move-object v1, p0

    move-object v4, v7

    move-object v5, v10

    invoke-direct/range {v1 .. v6}, Lcom/moba/unityplugin/ShareFacebook;->shareWithDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "shareContent, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "shareContent, loginType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method private shareSilence(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x2

    const-string v1, "ShareFacebook"

    if-eq p5, v0, :cond_3

    const/4 v0, 0x1

    if-ne p5, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    if-ne p5, v0, :cond_1

    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/ShareFacebook;->buildSharePhotoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/SharePhotoContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareResultCallback:Lcom/facebook/FacebookCallback;

    invoke-static {p1, p2}, Lcom/facebook/share/ShareApi;->share(Lcom/facebook/share/model/ShareContent;Lcom/facebook/FacebookCallback;)V

    goto/16 :goto_1

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo p2, "shareSilence, ShareDialog can not show shareType: "

    if-eqz p1, :cond_2

    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    :goto_0
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    const-string p5, "privacy"

    const-string/jumbo v0, "{\"value\":\"EVERYONE\"}"

    invoke-virtual {p3, p5, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    const-string p5, "link"

    invoke-virtual {p3, p5, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-eqz p2, :cond_5

    const-string p1, "caption"

    invoke-virtual {p3, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    if-eqz p4, :cond_6

    const-string p1, "description"

    invoke-virtual {p3, p1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    new-instance p1, Lcom/facebook/GraphRequest;

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object p2

    const-string p4, "me/feed"

    sget-object p5, Lcom/facebook/HttpMethod;->POST:Lcom/facebook/HttpMethod;

    invoke-direct {p1, p2, p4, p3, p5}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;)V

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestShareSilence:Lcom/facebook/GraphRequest;

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallbackShareSilence:Lcom/facebook/GraphRequest$Callback;

    invoke-virtual {p1, p2}, Lcom/facebook/GraphRequest;->setCallback(Lcom/facebook/GraphRequest$Callback;)V

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestShareSilence:Lcom/facebook/GraphRequest;

    invoke-virtual {p1}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_7

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareSilence, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareSilence, loginType: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", error: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private shareWithDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4

    const-string v0, "ShareFacebook"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    if-nez v1, :cond_0

    new-instance v1, Lcom/facebook/share/widget/ShareDialog;

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v2, Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/facebook/share/widget/ShareDialog;-><init>(Landroid/app/Activity;)V

    iput-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareResultCallback:Lcom/facebook/FacebookCallback;

    invoke-virtual {v1, v2, v3}, Lcom/facebook/share/widget/ShareDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 v1, 0x2

    const-string/jumbo v2, "shareWithDialog, ShareDialog can not show shareType: "

    if-ne p5, v1, :cond_3

    :try_start_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/ShareFacebook;->buildShareVideoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/ShareVideoContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->canShow(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->show(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string/jumbo p1, "shareWithDialog, SHARE_TYPE_VIDEO, error: ShareDialog can not show content"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_3
    const/4 v1, 0x3

    if-ne p5, v1, :cond_6

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/ShareFacebook;->buildSharePhotoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/SharePhotoContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->canShow(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->show(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string/jumbo p1, "shareWithDialog, SHARE_TYPE_LOCAL_IMAGE, error: ShareDialog can not show content"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_6
    const/4 v1, 0x1

    if-ne p5, v1, :cond_9

    const-string v1, "UTF8"

    invoke-static {p1, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/ShareFacebook;->buildShareLinkContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/ShareLinkContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->canShow(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDialog:Lcom/facebook/share/widget/ShareDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/ShareDialog;->show(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string/jumbo p1, "shareWithDialog, SHARE_TYPE_ONLINE_IMAGE, error: ShareDialog can not show content"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    goto :goto_0

    :cond_9
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_b

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareWithDialog, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareWithDialog, loginType: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", error: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookShareFailed(Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public AskHelp(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "ShareFacebook"

    const-string v1, "AskHelp, appLinkUrl: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", previewImageUrl: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/facebook/share/model/AppInviteContent$Builder;

    invoke-direct {v1}, Lcom/facebook/share/model/AppInviteContent$Builder;-><init>()V

    invoke-virtual {v1, p1}, Lcom/facebook/share/model/AppInviteContent$Builder;->setApplinkUrl(Ljava/lang/String;)Lcom/facebook/share/model/AppInviteContent$Builder;

    invoke-virtual {v1, p2}, Lcom/facebook/share/model/AppInviteContent$Builder;->setPreviewImageUrl(Ljava/lang/String;)Lcom/facebook/share/model/AppInviteContent$Builder;

    invoke-virtual {v1}, Lcom/facebook/share/model/AppInviteContent$Builder;->build()Lcom/facebook/share/model/AppInviteContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

    if-nez p2, :cond_1

    new-instance p2, Lcom/facebook/share/widget/AppInviteDialog;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-direct {p2, v1}, Lcom/facebook/share/widget/AppInviteDialog;-><init>(Landroid/app/Activity;)V

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogResultCallbackAsk:Lcom/facebook/FacebookCallback;

    invoke-virtual {p2, v1, v2}, Lcom/facebook/share/widget/AppInviteDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    :cond_1
    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/AppInviteDialog;->canShow(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogAsk:Lcom/facebook/share/widget/AppInviteDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/AppInviteDialog;->show(Lcom/facebook/share/model/AppInviteContent;)V

    const/4 p1, 0x1

    return p1

    :cond_2
    const-string p1, "AppInviteDialog can not show content"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookAskHelpFailed(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "AskHelp, error: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookAskHelpFailed(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method FacebookSendToMessageFailed(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "Unkhown Error"

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FacebookSendToMessageFailed, errorMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_SendToMessageFailed"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method FacebookSendToMessageSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "FacebookSendToMessageSuccess"

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_SendToMessageSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public GetLiveEventData()Lcom/moba/unityplugin/FbEventData;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    return-object v0
.end method

.method public Invite(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/moba/unityplugin/ShareFacebook;->Invite(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public Invite(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "ShareFacebook"

    const-string v1, "Invite, appLinkUrl: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", previewImageUrl: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", promotionText: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", promotionCode: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/facebook/share/model/AppInviteContent$Builder;

    invoke-direct {v1}, Lcom/facebook/share/model/AppInviteContent$Builder;-><init>()V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, p1}, Lcom/facebook/share/model/AppInviteContent$Builder;->setApplinkUrl(Ljava/lang/String;)Lcom/facebook/share/model/AppInviteContent$Builder;

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v1, p2}, Lcom/facebook/share/model/AppInviteContent$Builder;->setPreviewImageUrl(Ljava/lang/String;)Lcom/facebook/share/model/AppInviteContent$Builder;

    :cond_2
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    if-eqz p4, :cond_3

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v1, p3, p4}, Lcom/facebook/share/model/AppInviteContent$Builder;->setPromotionDetails(Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/AppInviteContent$Builder;

    :cond_3
    invoke-virtual {v1}, Lcom/facebook/share/model/AppInviteContent$Builder;->build()Lcom/facebook/share/model/AppInviteContent;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

    if-nez p2, :cond_4

    new-instance p2, Lcom/facebook/share/widget/AppInviteDialog;

    iget-object p3, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast p3, Landroid/app/Activity;

    invoke-direct {p2, p3}, Lcom/facebook/share/widget/AppInviteDialog;-><init>(Landroid/app/Activity;)V

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

    iget-object p3, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    iget-object p4, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialogResultCallback:Lcom/facebook/FacebookCallback;

    invoke-virtual {p2, p3, p4}, Lcom/facebook/share/widget/AppInviteDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    :cond_4
    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/AppInviteDialog;->canShow(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppInviteDialog:Lcom/facebook/share/widget/AppInviteDialog;

    invoke-virtual {p2, p1}, Lcom/facebook/share/widget/AppInviteDialog;->show(Lcom/facebook/share/model/AppInviteContent;)V

    const/4 p1, 0x1

    return p1

    :cond_5
    const-string p1, "AppInviteDialog can not show content"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookInviteFailed(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Invite, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookInviteFailed(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public Like(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$10;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/moba/unityplugin/ShareFacebook$10;-><init>(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Like, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShareFacebook"

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public SendToMessage(Ljava/util/HashMap;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "url"

    const-string v1, "link"

    const-string v2, "description"

    const-string/jumbo v3, "title"

    const-string v4, "SendToMessage, link, error: "

    :try_start_0
    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_1
    const-string p1, ""

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_3
    new-instance v0, Lcom/facebook/share/model/ShareLinkContent$Builder;

    invoke-direct {v0}, Lcom/facebook/share/model/ShareLinkContent$Builder;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_4

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setContentUrl(Landroid/net/Uri;)Lcom/facebook/share/model/ShareContent$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_4
    :goto_0
    invoke-virtual {v0}, Lcom/facebook/share/model/ShareLinkContent$Builder;->build()Lcom/facebook/share/model/ShareLinkContent;

    move-result-object p1

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

    if-nez v0, :cond_5

    new-instance v0, Lcom/facebook/share/widget/MessageDialog;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/facebook/share/widget/MessageDialog;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialogResultCallback:Lcom/facebook/FacebookCallback;

    invoke-virtual {v0, v1, v2}, Lcom/facebook/share/widget/MessageDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

    invoke-virtual {v0, p1}, Lcom/facebook/share/widget/MessageDialog;->canShow(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDialog:Lcom/facebook/share/widget/MessageDialog;

    invoke-virtual {v0, p1}, Lcom/facebook/share/widget/MessageDialog;->show(Ljava/lang/Object;)V

    goto :goto_1

    :cond_6
    const-string p1, "MessageDialog can not show content"

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookSendToMessageFailed(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SendToMessage, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ShareFacebook;->FacebookSendToMessageFailed(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public configDeveloperInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "configDeveloperInfo, error: "

    iget-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsInited:Z

    const/4 v2, 0x1

    if-ne v2, v1, :cond_0

    return-void

    :cond_0
    iput-boolean v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsInited:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    const-string v2, "ShareFacebook"

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "configDeveloperInfo, appID: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", permission: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppKey:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {p2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mPermissions:Ljava/util/List;

    :try_start_0
    invoke-static {p1}, Lcom/facebook/FacebookSdk;->setApplicationId(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/facebook/FacebookSdk;->sdkInitialize(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/facebook/appevents/AppEventsLogger;->newLogger(Landroid/content/Context;)Lcom/facebook/appevents/AppEventsLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mProfileTracker:Lcom/facebook/ProfileTracker;

    if-nez p1, :cond_4

    new-instance p1, Lcom/moba/unityplugin/ShareFacebook$1;

    invoke-direct {p1, p0}, Lcom/moba/unityplugin/ShareFacebook$1;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mProfileTracker:Lcom/facebook/ProfileTracker;

    :cond_4
    invoke-static {}, Lcom/facebook/CallbackManager$Factory;->create()Lcom/facebook/CallbackManager;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mLoginResultCallback:Lcom/facebook/FacebookCallback;

    invoke-virtual {p1, p2, v0}, Lcom/facebook/login/LoginManager;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    return-void
.end method

.method public doGraphRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$8;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/moba/unityplugin/ShareFacebook$8;-><init>(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method doGraphRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lcom/facebook/AccessToken;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/facebook/AccessToken;",
            ")V"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/facebook/HttpMethod;->DELETE:Lcom/facebook/HttpMethod;

    const-string v1, "get"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    goto :goto_0

    :cond_0
    const-string v1, "post"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/facebook/HttpMethod;->POST:Lcom/facebook/HttpMethod;

    goto :goto_0

    :cond_1
    const-string v1, "delete"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object v0, Lcom/facebook/HttpMethod;->DELETE:Lcom/facebook/HttpMethod;

    :cond_2
    :goto_0
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :cond_4
    new-instance p3, Lcom/facebook/GraphRequest;

    invoke-direct {p3, p4, p2, p1, v0}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;)V

    iput-object p3, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequest:Lcom/facebook/GraphRequest;

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallback:Lcom/facebook/GraphRequest$Callback;

    invoke-virtual {p3, p1}, Lcom/facebook/GraphRequest;->setCallback(Lcom/facebook/GraphRequest$Callback;)V

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequest:Lcom/facebook/GraphRequest;

    invoke-virtual {p1}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    const/16 p2, 0x3ff

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/moba/unityplugin/ShareFacebook;->graphRequestFailed(ILjava/lang/String;)V

    :goto_2
    return-void
.end method

.method getUserInformation()V
    .locals 8

    iget-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    const-string v1, "ShareFacebook"

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "getUserInformation..."

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "getUserInformation, error: accesstoken is null"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    return-void

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "getUserInformation"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "id,name,email,link,locale,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->PictureParams:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fields"

    invoke-virtual {v5, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/facebook/GraphRequest;

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v3

    const-string v4, "me"

    sget-object v6, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    iget-object v7, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestCallbackGetUserInformation:Lcom/facebook/GraphRequest$Callback;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGraphRequestGetUserInformation:Lcom/facebook/GraphRequest;

    invoke-virtual {v0}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;

    return-void
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "ShareFacebook"

    const-string v1, ""

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mDictinaryData:Ljava/util/HashMap;

    if-eqz v2, :cond_1

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mDictinaryData:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getValue, Don\'t have key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v1

    :cond_3
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "getValue, key is null or empty"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object v1
.end method

.method public logEvent(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "currencyCode"

    const-string/jumbo v1, "value"

    const-string/jumbo v2, "type"

    const-string v3, "body"

    const-string v4, "logEvent, error: "

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    const-string v6, "ShareFacebook"

    if-eqz v5, :cond_0

    const-string v5, "logEvent"

    invoke-static {v6, v5}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object v5, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

    if-nez v5, :cond_2

    return-void

    :cond_2
    :try_start_0
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v7, ""

    if-eqz v5, :cond_3

    :try_start_1
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v3, v7

    :goto_0
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v2, v7

    :goto_1
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_2

    :cond_5
    move-object v1, v7

    :goto_2
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_6
    :try_start_2
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const-wide/16 v0, 0x0

    :goto_3
    const-string v5, "Purchase"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-static {v7}, Ljava/util/Currency;->getInstance(Ljava/lang/String;)Ljava/util/Currency;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/facebook/appevents/AppEventsLogger;->logPurchase(Ljava/math/BigDecimal;Ljava/util/Currency;)V

    goto/16 :goto_5

    :cond_8
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_9

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "logEvent, key: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", value: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    invoke-virtual {v0}, Landroid/os/Bundle;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

    invoke-virtual {p1, v3}, Lcom/facebook/appevents/AppEventsLogger;->logEvent(Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mAppEventsLogger:Lcom/facebook/appevents/AppEventsLogger;

    invoke-virtual {p1, v3, v0}, Lcom/facebook/appevents/AppEventsLogger;->logEvent(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_5
    return-void
.end method

.method public login()V
    .locals 3

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->isLoggedIn()Z

    move-result v0

    const-string v1, "ShareFacebook"

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "login, isLoggedIn..."

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/ShareFacebook;->getUserInformation()V

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "login"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mAccessTokenTracker:Lcom/facebook/AccessTokenTracker;

    if-nez v0, :cond_3

    new-instance v0, Lcom/moba/unityplugin/ShareFacebook$4;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/ShareFacebook$4;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mAccessTokenTracker:Lcom/facebook/AccessTokenTracker;

    :cond_3
    const/4 v0, 0x1

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object v0

    sget-object v1, Lcom/facebook/login/LoginBehavior;->NATIVE_WITH_FALLBACK:Lcom/facebook/login/LoginBehavior;

    invoke-virtual {v0, v1}, Lcom/facebook/login/LoginManager;->setLoginBehavior(Lcom/facebook/login/LoginBehavior;)Lcom/facebook/login/LoginManager;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mPermissions:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/facebook/login/LoginManager;->logInWithReadPermissions(Landroid/app/Activity;Ljava/util/Collection;)V

    return-void
.end method

.method public logout()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mDictinaryData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mMessageDictionary:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGettingUserInformation:Z

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/login/LoginManager;->logOut()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "logout, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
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

    const-string v1, ", resultCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mCallbackManager:Lcom/facebook/CallbackManager;

    invoke-interface {v0, p1, p2, p3}, Lcom/facebook/CallbackManager;->onActivityResult(IILandroid/content/Intent;)Z

    return-void
.end method

.method public onPause()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGamePaused:Z

    return-void
.end method

.method public onResume()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGamePaused:Z

    sget v1, Lcom/moba/unityplugin/ShareFacebook;->PENDING_ACTION_LOGIN_SUCCESS:I

    iget v2, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginSuccess()V

    goto :goto_0

    :cond_0
    sget v1, Lcom/moba/unityplugin/ShareFacebook;->PENDING_ACTION_LOGIN_FAILED:I

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginFailed(Ljava/lang/String;)V

    :cond_1
    :goto_0
    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public sendGameRequest(Lorg/json/JSONObject;)V
    .locals 11

    const-string v0, "filters"

    const-string v1, "data"

    const-string/jumbo v2, "to"

    const-string v3, "actionType"

    const-string v4, "objectID"

    const-string v5, "message"

    const-string/jumbo v6, "title"

    const/16 v7, 0x3ff

    if-nez p1, :cond_0

    const-string p1, "parameter is error"

    invoke-direct {p0, v7, p1}, Lcom/moba/unityplugin/ShareFacebook;->gameRequestFailed(ILjava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, ""

    if-eqz v8, :cond_1

    :try_start_1
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_1
    move-object v6, v9

    :goto_0
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_2
    move-object v5, v9

    :goto_1
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    move-object v4, v9

    :goto_2
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v9

    :goto_3
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_6
    move-object v1, v9

    :goto_4
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_7
    new-instance p1, Lcom/facebook/share/model/GameRequestContent$Builder;

    invoke-direct {p1}, Lcom/facebook/share/model/GameRequestContent$Builder;-><init>()V

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    invoke-virtual {p1, v6}, Lcom/facebook/share/model/GameRequestContent$Builder;->setTitle(Ljava/lang/String;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_8
    if-eqz v5, :cond_9

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p1, v5}, Lcom/facebook/share/model/GameRequestContent$Builder;->setMessage(Ljava/lang/String;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_9
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    invoke-virtual {p1, v4}, Lcom/facebook/share/model/GameRequestContent$Builder;->setObjectId(Ljava/lang/String;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_a
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1, v8}, Lcom/facebook/share/model/GameRequestContent$Builder;->setRecipients(Ljava/util/List;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_b
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    invoke-virtual {p1, v1}, Lcom/facebook/share/model/GameRequestContent$Builder;->setData(Ljava/lang/String;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_c
    if-eqz v3, :cond_f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "send"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v0, Lcom/facebook/share/model/GameRequestContent$ActionType;->SEND:Lcom/facebook/share/model/GameRequestContent$ActionType;

    invoke-virtual {p1, v0}, Lcom/facebook/share/model/GameRequestContent$Builder;->setActionType(Lcom/facebook/share/model/GameRequestContent$ActionType;)Lcom/facebook/share/model/GameRequestContent$Builder;

    goto :goto_5

    :cond_d
    const-string v1, "askfor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v0, Lcom/facebook/share/model/GameRequestContent$ActionType;->ASKFOR:Lcom/facebook/share/model/GameRequestContent$ActionType;

    invoke-virtual {p1, v0}, Lcom/facebook/share/model/GameRequestContent$Builder;->setActionType(Lcom/facebook/share/model/GameRequestContent$ActionType;)Lcom/facebook/share/model/GameRequestContent$Builder;

    goto :goto_5

    :cond_e
    const-string/jumbo v1, "turn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/facebook/share/model/GameRequestContent$ActionType;->TURN:Lcom/facebook/share/model/GameRequestContent$ActionType;

    invoke-virtual {p1, v0}, Lcom/facebook/share/model/GameRequestContent$Builder;->setActionType(Lcom/facebook/share/model/GameRequestContent$ActionType;)Lcom/facebook/share/model/GameRequestContent$Builder;

    :cond_f
    :goto_5
    if-eqz v9, :cond_11

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app_users"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    sget-object v0, Lcom/facebook/share/model/GameRequestContent$Filters;->APP_USERS:Lcom/facebook/share/model/GameRequestContent$Filters;

    invoke-virtual {p1, v0}, Lcom/facebook/share/model/GameRequestContent$Builder;->setFilters(Lcom/facebook/share/model/GameRequestContent$Filters;)Lcom/facebook/share/model/GameRequestContent$Builder;

    invoke-virtual {p1, v2}, Lcom/facebook/share/model/GameRequestContent$Builder;->setRecipients(Ljava/util/List;)Lcom/facebook/share/model/GameRequestContent$Builder;

    goto :goto_6

    :cond_10
    const-string v1, "app_non_users"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/facebook/share/model/GameRequestContent$Filters;->APP_NON_USERS:Lcom/facebook/share/model/GameRequestContent$Filters;

    invoke-virtual {p1, v0}, Lcom/facebook/share/model/GameRequestContent$Builder;->setFilters(Lcom/facebook/share/model/GameRequestContent$Filters;)Lcom/facebook/share/model/GameRequestContent$Builder;

    invoke-virtual {p1, v2}, Lcom/facebook/share/model/GameRequestContent$Builder;->setRecipients(Ljava/util/List;)Lcom/facebook/share/model/GameRequestContent$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v7, p1}, Lcom/moba/unityplugin/ShareFacebook;->gameRequestFailed(ILjava/lang/String;)V

    :cond_11
    :goto_6
    return-void
.end method

.method sendLoginFailed(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    iget-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGamePaused:Z

    if-ne v0, v1, :cond_0

    sget v0, Lcom/moba/unityplugin/ShareFacebook;->PENDING_ACTION_LOGIN_FAILED:I

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mErrorMessage:Ljava/lang/String;

    return-void

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const-string p1, "Unkhown Error"

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "sendLoginFailed, errorMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_LoginFailed"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method sendLoginSuccess()V
    .locals 3

    const/4 v0, 0x1

    iget-boolean v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mIsGamePaused:Z

    if-ne v0, v1, :cond_0

    sget v0, Lcom/moba/unityplugin/ShareFacebook;->PENDING_ACTION_LOGIN_SUCCESS:I

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    return-void

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mPendingAction:I

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "ShareFacebook"

    const-string/jumbo v1, "sendLoginSuccess"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    const-string v1, "__FB_LoginSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setGameObjectName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mGameObjectName:Ljava/lang/String;

    return-void
.end method

.method public setPicture(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->PictureParams:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public share(Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x2

    iput v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mShareDictionary:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->hasToken()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->shareContent()V

    return-void

    :cond_0
    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object p1

    sget-object v0, Lcom/facebook/login/DefaultAudience;->FRIENDS:Lcom/facebook/login/DefaultAudience;

    invoke-virtual {p1, v0}, Lcom/facebook/login/LoginManager;->setDefaultAudience(Lcom/facebook/login/DefaultAudience;)Lcom/facebook/login/LoginManager;

    sget-object v0, Lcom/facebook/login/LoginBehavior;->NATIVE_WITH_FALLBACK:Lcom/facebook/login/LoginBehavior;

    invoke-virtual {p1, v0}, Lcom/facebook/login/LoginManager;->setLoginBehavior(Lcom/facebook/login/LoginBehavior;)Lcom/facebook/login/LoginManager;

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook;->mPermissions:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/facebook/login/LoginManager;->logInWithPublishPermissions(Landroid/app/Activity;Ljava/util/Collection;)V

    return-void
.end method

.method public startCreateLiveEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "publish_video"

    const-string v1, "ShareFacebook"

    const-string/jumbo v2, "startCreateLiveEvent, userID: "

    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    invoke-virtual {v3}, Lcom/moba/unityplugin/FbEventData;->reset()V

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    invoke-virtual {v3, p1}, Lcom/moba/unityplugin/FbEventData;->setTitle(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mLiveEventData:Lcom/moba/unityplugin/FbEventData;

    invoke-virtual {p1, p2}, Lcom/moba/unityplugin/FbEventData;->setDescription(Ljava/lang/String;)V

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "startCreateLiveEvent, error: currentAccessToken is null"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string p1, "not login"

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/facebook/AccessToken;->getUserId()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ShareFacebook;->hasPermission(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x3

    iput p1, p0, Lcom/moba/unityplugin/ShareFacebook;->mCurrentLoginType:I

    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object p1

    sget-object p2, Lcom/facebook/login/DefaultAudience;->NONE:Lcom/facebook/login/DefaultAudience;

    invoke-virtual {p1, p2}, Lcom/facebook/login/LoginManager;->setDefaultAudience(Lcom/facebook/login/DefaultAudience;)Lcom/facebook/login/LoginManager;

    sget-object p2, Lcom/facebook/login/LoginBehavior;->NATIVE_WITH_FALLBACK:Lcom/facebook/login/LoginBehavior;

    invoke-virtual {p1, p2}, Lcom/facebook/login/LoginManager;->setLoginBehavior(Lcom/facebook/login/LoginBehavior;)Lcom/facebook/login/LoginManager;

    iget-object p2, p0, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/facebook/login/LoginManager;->logInWithPublishPermissions(Landroid/app/Activity;Ljava/util/Collection;)V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/moba/unityplugin/ShareFacebook;->createLiveEvent()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "startCreateLiveEvent, error: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public stopLive()V
    .locals 9

    const-string v0, "ShareFacebook"

    const-string/jumbo v1, "stopLive, userID: "

    const-string v2, "/"

    :try_start_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "stopLive, error: currentAccessToken is null"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v4}, Lcom/facebook/AccessToken;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance v1, Lcom/facebook/GraphRequest;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?end_live_video=true"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    sget-object v7, Lcom/facebook/HttpMethod;->POST:Lcom/facebook/HttpMethod;

    new-instance v8, Lcom/moba/unityplugin/ShareFacebook$7;

    invoke-direct {v8, p0}, Lcom/moba/unityplugin/ShareFacebook$7;-><init>(Lcom/moba/unityplugin/ShareFacebook;)V

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    invoke-virtual {v1}, Lcom/facebook/GraphRequest;->executeAsync()Lcom/facebook/GraphRequestAsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stopLive, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
