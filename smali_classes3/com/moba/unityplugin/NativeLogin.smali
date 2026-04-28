.class public Lcom/moba/unityplugin/NativeLogin;
.super Ljava/lang/Object;
.source "NativeLogin.java"


# static fields
.field public static final LibName:Ljava/lang/String; = "libnativelogin"

.field public static final TAG:Ljava/lang/String; = "NativeLoginJ"

.field private static mAdvertisingID:Ljava/lang/String;

.field private static mAndroidID:Ljava/lang/String;

.field private static mAppSetID:Ljava/lang/String;

.field private static mCurrentActivity:Landroid/app/Activity;

.field private static mDRMID:Ljava/lang/String;

.field private static mDeviceID:Ljava/lang/String;

.field private static mDeviceUniqueID:Ljava/lang/String;

.field private static mDeviceUniqueIdentifier:Ljava/lang/String;

.field private static mInitialized:Z

.field private static mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static mLoggable:Z

.field private static mMacAddress:Ljava/lang/String;

.field private static mNLSOLoaded:Z

.field private static mOAID:Ljava/lang/String;

.field private static mVerifyResult:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;


# direct methods
.method static bridge synthetic -$$Nest$sfgetmLoggable()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputmAdvertisingID(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmAndroidID(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smnativePostOnMainLooperCallback(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/NativeLogin;->nativePostOnMainLooperCallback(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smnativeRunOnUIThreadCallback(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/NativeLogin;->nativeRunOnUIThreadCallback(J)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mVerifyResult:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mCurrentActivity:Landroid/app/Activity;

    const-string v0, ""

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native SendReport(II)V
.end method

.method public static customerServiceClick()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnCustomerServiceClick()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "customerServiceClick, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeLoginJ"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static getAccountName()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceID()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getAccountName, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAccountName, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object v1
.end method

.method public static getAdvertisingID()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "none"

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/moba/unityplugin/NativeLogin$2;

    invoke-direct {v3, v1}, Lcom/moba/unityplugin/NativeLogin$2;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAdvertisingID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAdvertisingID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAdvertisingID:Ljava/lang/String;

    return-object v0
.end method

.method public static getAndroidID()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "none"

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/moba/unityplugin/NativeLogin$1;

    invoke-direct {v3, v1}, Lcom/moba/unityplugin/NativeLogin$1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x2

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAndroidID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAndroidID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAndroidID:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppSetID()Ljava/lang/String;
    .locals 4

    const-string v0, "NativeLoginJ"

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/unityplugin/AndroidUtile;->GetAppSetID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAppSetID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    :cond_2
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAppSetID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mAppSetID:Ljava/lang/String;

    return-object v0
.end method

.method public static getAssetsRegionGroup()I
    .locals 5

    const-string v0, "NativeLoginJ"

    const/4 v1, -0x1

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lcom/moba/unityplugin/AndroidUtile;->GetAssetsRegionGroup(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getAssetsRegionGroup, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAssetsRegionGroup, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v1
.end method

.method public static getAssetsTier()I
    .locals 4

    const-string v0, "NativeLoginJ"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/unityplugin/AndroidUtile;->GetAssetsTier(Landroid/app/Activity;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAssetsTier, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v1, -0x1

    :goto_0
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAssetsTier, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v1
.end method

.method public static getAuthKey()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, "gps_adid="

    const-string v2, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAdvertisingID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&android_id="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAndroidID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&device_unique_id="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getAuthKey, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getAuthKey, ret: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object v2
.end method

.method public static getBuildBrand()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getBuildBrand, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getBuildBrand, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getBuildDevice()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getBuildDevice, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getBuildDevice, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getCountry()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->getCountry()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getCountry, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getCountry, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getCurrentActivity()Landroid/app/Activity;
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mCurrentActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/NativeLogin;->mCurrentActivity:Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getCurrentActivity, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeLoginJ"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mCurrentActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public static getDRMID()Ljava/lang/String;
    .locals 8

    const-string v0, "NativeLoginJ"

    const-string v1, "getDRMID, Throwable: "

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/util/UUID;

    const-wide v4, -0x121074568629b532L    # -3.563403477674908E221

    const-wide v6, -0x5c37d8232ae2de13L

    invoke-direct {v3, v4, v5, v6, v7}, Ljava/util/UUID;-><init>(JJ)V

    new-instance v4, Landroid/media/MediaDrm;

    invoke-direct {v4, v3}, Landroid/media/MediaDrm;-><init>(Ljava/util/UUID;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    const-string v2, "deviceUniqueId"

    invoke-virtual {v4, v2}, Landroid/media/MediaDrm;->getPropertyByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Lcom/moba/unityplugin/utils/HashUtils;->MD5([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    :try_start_2
    invoke-virtual {v4}, Landroid/media/MediaDrm;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    goto :goto_2

    :catchall_1
    move-exception v2

    goto :goto_1

    :catchall_2
    move-exception v3

    move-object v4, v2

    move-object v2, v3

    :goto_1
    :try_start_3
    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_1
    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    :goto_2
    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    if-nez v1, :cond_3

    const-string v1, ""

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    :cond_3
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDRMID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDRMID:Ljava/lang/String;

    return-object v0

    :catchall_3
    move-exception v0

    if-eqz v4, :cond_5

    :try_start_4
    invoke-virtual {v4}, Landroid/media/MediaDrm;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    :cond_5
    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public static getDeviceID()Ljava/lang/String;
    .locals 6

    const-string v0, "NativeLoginJ"

    const-string v1, "and_taptest_"

    const-string v2, "and_"

    const-string v3, "and_test_"

    sget-object v4, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v4

    const-string v5, "and_test"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v3, "and_taptap_test"

    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDeviceID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceID:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeviceInfo()Ljava/lang/String;
    .locals 9

    const-string v0, "NativeLoginJ"

    const-string v1, "&idfa=&idfv=&os_version="

    const-string v2, "gps_adid="

    const-string v3, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v4

    const-string v5, "Switch_Optimize_DeviceInfo"

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v4

    const-string v7, "Optimize_DeviceInfo"

    invoke-static {v4, v7, v6}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v5, :cond_0

    const/4 v6, 0x1

    :cond_0
    if-eqz v6, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAdvertisingID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "none"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-string v2, "&android_id="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAndroidID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getOSVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&device_name="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/moonton/sdk/DeviceInformation;->LazyGetAll()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_2
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&issimulator="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/Utils;->CheckEmulator()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->IsEmulatorX86()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    const-string v4, "0"

    goto :goto_4

    :cond_5
    :goto_3
    const-string v4, "1"

    :goto_4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v2

    move-object v8, v2

    move-object v2, v1

    move-object v1, v8

    goto :goto_5

    :catchall_1
    move-exception v1

    move-object v2, v3

    :goto_5
    sget-boolean v4, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v4, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "getDeviceInfo, Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    move-object v1, v2

    :goto_6
    if-nez v1, :cond_7

    goto :goto_7

    :cond_7
    const-string v2, "\r"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "|"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    :goto_7
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDeviceInfo, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-object v3
.end method

.method public static getDeviceModel()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getDeviceModel, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceModel, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getDeviceName()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    sget-object v2, Landroid/os/Build;->PRODUCT:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getDeviceName, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceName, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getDeviceUniqueID()Ljava/lang/String;
    .locals 10

    const-string v0, "NativeLoginJ"

    const-string v1, "getDeviceUniqueID, wlan0: "

    const-string v2, "getDeviceUniqueID, ANDROID_ID: "

    const-string v3, "getDeviceUniqueID, wlan0, Throwable: "

    const-string v4, "getDeviceUniqueID, ANDROID_ID, Throwable: "

    const-string v5, "getDeviceUniqueID, getDeviceId: "

    const-string v6, "getDeviceUniqueID, getDeviceId, Throwable: "

    sget-object v7, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v7

    const-string v8, "phone"

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    sget-boolean v7, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    const/4 v5, 0x0

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_1
    sget-boolean v7, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v7, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v5, 0x1

    :goto_0
    sget-object v6, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const-string v7, ""

    if-nez v6, :cond_3

    :try_start_2
    sput-object v7, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    :cond_3
    if-nez v5, :cond_5

    sget-object v5, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-ne v5, v7, :cond_5

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "android_id"

    invoke-static {v5, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    sget-boolean v5, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    sget-boolean v5, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    if-nez v2, :cond_5

    sput-object v7, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    :cond_5
    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    if-ne v2, v7, :cond_9

    const-string v2, "00000000000000000000000000000000"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    const/4 v4, 0x0

    :try_start_5
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/FileReader;

    const-string v8, "/sys/class/net/wlan0/address"

    invoke-direct {v6, v8}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_2
    :try_start_7
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_4

    :catchall_2
    move-exception v4

    goto :goto_3

    :catchall_3
    move-exception v5

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    :goto_3
    :try_start_8
    sget-boolean v6, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v6, :cond_6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :cond_6
    if-eqz v5, :cond_7

    goto :goto_2

    :catchall_4
    :cond_7
    :goto_4
    :try_start_9
    const-string v3, ":"

    invoke-virtual {v2, v3, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_9

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_5

    :catchall_5
    move-exception v1

    if-eqz v5, :cond_8

    :try_start_a
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_6
    :cond_8
    :try_start_b
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_9

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceUniqueID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_5
    :try_start_c
    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    invoke-static {v1}, Lcom/moba/unityplugin/utils/HashUtils;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_6

    :catchall_8
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceUniqueID, MD5, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_6
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDeviceUniqueID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueID:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeviceUniqueIdentifier()Ljava/lang/String;
    .locals 7

    const-string v0, "__Java_JsonDeviceID__"

    const-string v1, "NativeLoginJ"

    const-string v2, "getDeviceUniqueIdentifier, save java and csharp: "

    const-string v3, "getDeviceUniqueIdentifier, exists csharp: "

    const-string v4, "getDeviceUniqueIdentifier, exists java: "

    sget-object v5, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "JsonDeviceID"

    if-eqz v5, :cond_2

    :try_start_1
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-static {v4, v6}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    sget-boolean v4, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    sget-object v3, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAndroidID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAdvertisingID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v3

    sget-object v4, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-static {v3, v0, v4}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    sget-object v3, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-static {v0, v6, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceUniqueIdentifier, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getDeviceUniqueIdentifier, ret: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mDeviceUniqueIdentifier:Ljava/lang/String;

    return-object v0
.end method

.method public static getMacAddress()Ljava/lang/String;
    .locals 4

    const-string v0, "NativeLoginJ"

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getMacAddressFromSystem()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getMacAddressFromFile()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/16 v2, 0x18

    if-lt v1, v2, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getMacAddressFromHardware()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getMacAddress, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    if-nez v1, :cond_4

    const-string v1, ""

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    :cond_4
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getMacAddress, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mMacAddress:Ljava/lang/String;

    return-object v0
.end method

.method public static getMacAddressFromFile()Ljava/lang/String;
    .locals 8

    const-string v0, "NativeLoginJ"

    const-string v1, "getMacAddressFromFile, Throwable: "

    const-string v2, ""

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    const-string v6, "/sys/class/net/wlan0/address"

    invoke-direct {v5, v6}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    goto :goto_2

    :catchall_1
    move-exception v3

    goto :goto_0

    :catchall_2
    move-exception v4

    move-object v7, v4

    move-object v4, v3

    move-object v3, v7

    :goto_0
    :try_start_3
    sget-boolean v5, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :cond_0
    if-eqz v4, :cond_1

    :try_start_4
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    nop

    :cond_1
    :goto_1
    move-object v1, v2

    :goto_2
    if-nez v1, :cond_2

    goto :goto_3

    :cond_2
    const-string v3, "\r"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "|"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    :goto_3
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getMacAddressFromFile, ret: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v2

    :catchall_4
    move-exception v0

    if-eqz v4, :cond_4

    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_4
    throw v0
.end method

.method public static getMacAddressFromHardware()Ljava/lang/String;
    .locals 12

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v3, 0x0

    move-object v5, v1

    const/4 v4, 0x0

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge v4, v6, :cond_4

    :try_start_2
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/NetworkInterface;

    invoke-virtual {v6}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    const-string/jumbo v8, "wlan0"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {v6}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object v6

    if-eqz v6, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    :goto_1
    array-length v9, v6

    const/4 v10, 0x1

    if-ge v8, v9, :cond_1

    const-string v9, "%02x:"

    new-array v10, v10, [Ljava/lang/Object;

    aget-byte v11, v6, v8

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    aput-object v11, v10, v3

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v10

    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_2
    sget-boolean v6, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getMacAddressFromHardware, name: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", address bytes is null"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v6

    :try_start_3
    sget-boolean v7, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getMacAddressFromHardware, Throwable 1: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catchall_1
    move-exception v2

    goto :goto_3

    :catchall_2
    move-exception v2

    move-object v5, v1

    :goto_3
    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getMacAddressFromHardware, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    if-nez v5, :cond_5

    goto :goto_4

    :cond_5
    const-string v2, "\r"

    invoke-virtual {v5, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getMacAddressFromHardware, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return-object v1
.end method

.method public static getMacAddressFromSystem()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v2

    const-string/jumbo v3, "wifi"

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getMacAddressFromSystem, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getMacAddressFromSystem, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getOAID()Ljava/lang/String;
    .locals 7

    const-string v0, "NativeLoginJ"

    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "com.muf.sdk.oaidutil.Util"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "GetOAID"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v6

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOAID, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-object v1, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    sput-object v1, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    :cond_2
    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getOAID, ret: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mOAID:Ljava/lang/String;

    return-object v0
.end method

.method public static getOSLanguage()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->getCurrentLanguage()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getOSLanguage, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOSLanguage, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getOSName()Ljava/lang/String;
    .locals 4

    const-string v0, "NativeLoginJ"

    :try_start_0
    const-string v1, "android"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOSName, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v1, ""

    :goto_0
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    const-string v2, "getOSName, ret: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object v1
.end method

.method public static getOSVersion()Ljava/lang/String;
    .locals 5

    const-string v0, "NativeLoginJ"

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->getAndroidVersion()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getOSVersion, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOSVersion, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v1
.end method

.method public static getResult()I
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeGetResult()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getResult, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeLoginJ"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getVerifyResult()Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mVerifyResult:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    return-object v0
.end method

.method public static init(ZZ)V
    .locals 4

    const-string v0, "NativeLoginJ"

    const-string v1, "libnativelogin"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    invoke-virtual {v2, v1, p0}, Lcom/moba/unityplugin/DynamicSOLoader;->copyOrMoveDynamicLibrary(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    sput-boolean p0, Lcom/moba/unityplugin/NativeLogin;->mInitialized:Z

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object p0

    const-string v2, "kStartEngine4170"

    const/16 v3, 0x104a

    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    sget-boolean p0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz p0, :cond_1

    const-string p0, "init, copy, failed: libnativelogin"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->verifyDynamicLibrary(Ljava/lang/String;)Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/NativeLogin;->mVerifyResult:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "init, Throwable: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public static isChannelAvailable()Z
    .locals 5

    const-string v0, "NativeLoginJ"

    const/4 v1, 0x1

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    const-string v3, "and_vng"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    :goto_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    const-string v3, "and_ttcloud"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v3, "and_mlcloud"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "isChannelAvailable, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isChannelAvailable, ret: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return v1
.end method

.method public static isInitialized()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mInitialized:Z

    return v0
.end method

.method public static isNLSOLoaded()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mNLSOLoaded:Z

    return v0
.end method

.method public static isSplashVideoFinished()Z
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private static native nativeColdStart()V
.end method

.method private static native nativeGetResult()I
.end method

.method public static native nativeIsReportEnable()I
.end method

.method public static native nativeOnApplicationFocus(Z)V
.end method

.method public static native nativeOnApplicationPause()V
.end method

.method public static native nativeOnApplicationResume()V
.end method

.method public static native nativeOnApplicationStart()V
.end method

.method public static native nativeOnApplicationStop()V
.end method

.method public static native nativeOnCustomerServiceClick()V
.end method

.method private static native nativeOnLogicCopyFinished()V
.end method

.method public static native nativeOnNetworkProblemUrlOpen()V
.end method

.method private static native nativePostOnMainLooperCallback(J)V
.end method

.method private static native nativeRunOnUIThreadCallback(J)V
.end method

.method private static native nativeSetAccountName(Ljava/lang/String;)V
.end method

.method private static native nativeSetAdvertisingID(Ljava/lang/String;)V
.end method

.method private static native nativeSetAndroidID(Ljava/lang/String;)V
.end method

.method private static native nativeSetAppSetID(Ljava/lang/String;)V
.end method

.method private static native nativeSetAssetsRegionGroup(Ljava/lang/String;)V
.end method

.method private static native nativeSetAssetsTier(Ljava/lang/String;)V
.end method

.method private static native nativeSetAuthKey(Ljava/lang/String;)V
.end method

.method private static native nativeSetBuildBrand(Ljava/lang/String;)V
.end method

.method private static native nativeSetBuildDevice(Ljava/lang/String;)V
.end method

.method private static native nativeSetCountry(Ljava/lang/String;)V
.end method

.method private static native nativeSetDRMID(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceID(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceInfo(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceModel(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceName(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceUniqueID(Ljava/lang/String;)V
.end method

.method private static native nativeSetDeviceUniqueIdentifier(Ljava/lang/String;)V
.end method

.method private static native nativeSetLaunchCount(I)V
.end method

.method private static native nativeSetMacAddress(Ljava/lang/String;)V
.end method

.method private static native nativeSetOAID(Ljava/lang/String;)V
.end method

.method private static native nativeSetOSLanguage(Ljava/lang/String;)V
.end method

.method private static native nativeSetOSName(Ljava/lang/String;)V
.end method

.method private static native nativeSetOSVersion(Ljava/lang/String;)V
.end method

.method private static native nativeSetRealVersionXML(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method private static native nativeSetVersionXML(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static onLogicCopyFinished()Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnLogicCopyFinished()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLogicCopyFinished, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeLoginJ"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static postOnMainLooperFromNative(JJ)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/NativeLogin$4;

    invoke-direct {v1, p2, p3}, Lcom/moba/unityplugin/NativeLogin$4;-><init>(J)V

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "postOnMainLooperFromNative, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NativeLoginJ"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static reload(Ljava/lang/String;)V
    .locals 6

    sget-boolean v0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    const-string v1, "NativeLoginJ"

    if-eqz v0, :cond_0

    const-string v0, "reload..."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/moba/unityplugin/AppInfo;->reload(Landroid/app/Activity;Z)V

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLaunchCount()J

    move-result-wide v2

    long-to-int v0, v2

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetLaunchCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reload, nativeSetLaunchCount, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    :try_start_1
    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getExternalRealVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineVersion()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineInnerVersion()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineBuildVersion()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSaRev()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v2, v3, v4, v5}, Lcom/moba/unityplugin/NativeLogin;->nativeSetRealVersionXML(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-boolean v2, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reload, nativeSetRealVersionXML: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", Throwable: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public static runOnUIThreadFromNative(Landroid/app/Activity;J)V
    .locals 1

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/NativeLogin$3;

    invoke-direct {v0, p1, p2, p0}, Lcom/moba/unityplugin/NativeLogin$3;-><init>(JLandroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "runOnUIThreadFromNative, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NativeLoginJ"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static setLoggable(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    return-void
.end method

.method public static setSplashVideoFinished(Z)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/NativeLogin;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public static start(Ljava/lang/String;)I
    .locals 17

    const-string v1, ""

    const-string/jumbo v2, "start, nativeSetLaunchCount, Throwable: "

    const-string v0, "kStartEngine"

    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mInitialized:Z

    const/4 v4, 0x0

    const-string v5, "NativeLoginJ"

    if-nez v3, :cond_0

    const-string/jumbo v0, "start, not initialized"

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "kStartEngine4171"

    const/16 v2, 0x104b

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    return v4

    :cond_0
    sget-object v3, Lcom/moba/unityplugin/NativeLogin;->mVerifyResult:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    sget-object v6, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-eq v3, v6, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "kStartEngine4172"

    const/16 v2, 0x104c

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string/jumbo v0, "start, not verified"

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v3

    const-string v6, "kStartEngine4173"

    const/16 v7, 0x104d

    invoke-static {v3, v6, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v3

    const-string v6, "libnativelogin"

    invoke-virtual {v3, v6}, Lcom/moba/unityplugin/DynamicSOLoader;->loadDynamicLibrary(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    sput-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mNLSOLoaded:Z

    const/16 v3, 0x1050

    goto :goto_0

    :cond_2
    const/16 v3, 0x1051

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLaunchCount()J

    move-result-wide v6

    long-to-int v0, v6

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetLaunchCount(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_2
    sget-boolean v3, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getVersion()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLogIP()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLogPort()I

    move-result v8

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLoginIP()Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLoginPort()I

    move-result v10

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportIP()Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportPort()I

    move-result v12

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v13

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAdjust()Ljava/lang/String;

    move-result-object v14

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportIPAgent()Ljava/lang/String;

    move-result-object v15

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getGetVersionUrl()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v6 .. v16}, Lcom/moba/unityplugin/NativeLogin;->nativeSetVersionXML(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/AppInfo;->getExternalRealVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineVersion()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineInnerVersion()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineBuildVersion()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSaRev()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v2, v3, v6, v7}, Lcom/moba/unityplugin/NativeLogin;->nativeSetRealVersionXML(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceUniqueIdentifier(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceUniqueID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceUniqueID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAndroidID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAndroidID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAdvertisingID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAdvertisingID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAppSetID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAppSetID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDRMID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDRMID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getOAID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetOAID(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetMacAddress(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAccountName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAccountName(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAuthKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAuthKey(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetCountry(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceInfo()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceInfo(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAssetsTier()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAssetsTier(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getAssetsRegionGroup()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetAssetsRegionGroup(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getBuildBrand()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetBuildBrand(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getBuildDevice()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetBuildDevice(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceModel()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceModel(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetDeviceName(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getOSName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetOSName(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getOSVersion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetOSVersion(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getOSLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->nativeSetOSLanguage(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "kStartEngine4178"

    const/16 v2, 0x1052

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeColdStart()V

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "kStartEngine4174"

    const/16 v2, 0x104e

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v0, 0x2

    return v0

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "kStartEngine4175"

    const/16 v3, 0x104f

    invoke-static {v1, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    sget-boolean v1, Lcom/moba/unityplugin/NativeLogin;->mLoggable:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "start, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return v4
.end method
