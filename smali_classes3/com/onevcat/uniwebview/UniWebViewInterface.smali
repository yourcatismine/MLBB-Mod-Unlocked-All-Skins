.class public Lcom/onevcat/uniwebview/UniWebViewInterface;
.super Ljava/lang/Object;
.source "UniWebViewInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;
    }
.end annotation


# static fields
.field private static deviceInfo:Ljava/lang/String; = null

.field static mDebugLoadUrl:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$sfgetdeviceInfo()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/onevcat/uniwebview/UniWebViewInterface;->deviceInfo:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sm_getUnityActivity()Landroid/app/Activity;
    .locals 1

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewInterface;->_getUnityActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sm_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface;->_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static _getUnityActivity()Landroid/app/Activity;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method private static _sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "OnJavaMessage"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UniWebViewAndroidStaticListener"

    invoke-static {p2, p0, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addJavaScript(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$16;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$16;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static addJavascriptInterface(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    invoke-direct {v0, p0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static addPermissionTrustDomain(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$38;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$38;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static addSslExceptionDomain(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$40;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static addUrlScheme(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$18;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$18;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static animateTo(Ljava/lang/String;IIIIFFLjava/lang/String;)Z
    .locals 15

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v12, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v12, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v13, v1, [Z

    aput-boolean v0, v13, v0

    new-instance v14, Lcom/onevcat/uniwebview/UniWebViewInterface$15;

    move-object v1, v14

    move-object v2, p0

    move-object v3, v13

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object v11, v12

    invoke-direct/range {v1 .. v11}, Lcom/onevcat/uniwebview/UniWebViewInterface$15;-><init>(Ljava/lang/String;[ZIIIIFFLjava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v14}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x64

    invoke-virtual {v12, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    aget-boolean v0, v13, v0

    :cond_1
    :goto_0
    return v0
.end method

.method public static canGoBack(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v2, v2, [Z

    aput-boolean v0, v2, v0

    new-instance v3, Lcom/onevcat/uniwebview/UniWebViewInterface$29;

    invoke-direct {v3, p0, v2, v1}, Lcom/onevcat/uniwebview/UniWebViewInterface$29;-><init>(Ljava/lang/String;[ZLjava/util/concurrent/CountDownLatch;)V

    invoke-static {v3}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v3, v4, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    aget-boolean p0, v2, v0

    return p0

    :cond_1
    :goto_1
    return v0
.end method

.method public static canGoForward(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v2, v2, [Z

    aput-boolean v0, v2, v0

    new-instance v3, Lcom/onevcat/uniwebview/UniWebViewInterface$30;

    invoke-direct {v3, p0, v2, v1}, Lcom/onevcat/uniwebview/UniWebViewInterface$30;-><init>(Ljava/lang/String;[ZLjava/util/concurrent/CountDownLatch;)V

    invoke-static {v3}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v3, v4, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    aget-boolean p0, v2, v0

    return p0

    :cond_1
    :goto_1
    return v0
.end method

.method public static cleanCache(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$22;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$22;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static clearCookies()V
    .locals 0

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebView;->clearCookies()V

    return-void
.end method

.method public static clearHttpAuthUsernamePassword(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewInterface;->_getUnityActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewInterface$23;

    invoke-direct {v1, v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$23;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static destroy(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$3;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$3;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static evaluateJavaScript(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$17;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$17;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static getCookie(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/onevcat/uniwebview/UniWebView;->getCookie(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewInterface$9;

    invoke-direct {v2, p0, v0, v1}, Lcom/onevcat/uniwebview/UniWebViewInterface$9;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v2}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x64

    invoke-virtual {v1, v2, v3, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p0, 0x0

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static getUserAgent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->getUniWebViewDialog(Ljava/lang/String;)Lcom/onevcat/uniwebview/UniWebViewDialog;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getUserAgent(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getWebViewAlpha(Ljava/lang/String;)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->getUniWebViewDialog(Ljava/lang/String;)Lcom/onevcat/uniwebview/UniWebViewDialog;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebViewAlpha()F

    move-result v0

    :cond_1
    :goto_0
    return v0
.end method

.method public static goBack(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$31;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$31;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static goForward(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$32;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$32;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static hide(Ljava/lang/String;ZIFLjava/lang/String;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v9, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v9, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v10, v1, [Z

    aput-boolean v0, v10, v0

    new-instance v11, Lcom/onevcat/uniwebview/UniWebViewInterface$14;

    move-object v1, v11

    move-object v2, p0

    move-object v3, v10

    move v4, p1

    move v5, p2

    move v6, p3

    move-object/from16 v7, p4

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lcom/onevcat/uniwebview/UniWebViewInterface$14;-><init>(Ljava/lang/String;[ZZIFLjava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v11}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x64

    invoke-virtual {v9, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    aget-boolean v0, v10, v0

    :cond_1
    :goto_0
    return v0
.end method

.method public static init(Ljava/lang/String;IIII)V
    .locals 8

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$2;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/onevcat/uniwebview/UniWebViewInterface$2;-><init>(Ljava/lang/String;Ljava/lang/String;IIII)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static load(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$5;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static loadHTMLString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static prepare()V
    .locals 3

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewInterface;->_getUnityActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewInterface$1;

    invoke-direct {v2, v1, v0}, Lcom/onevcat/uniwebview/UniWebViewInterface$1;-><init>(Landroid/app/Activity;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static print(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static refreshDeviceInfo(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/onevcat/uniwebview/UniWebViewInterface;->deviceInfo:Ljava/lang/String;

    return-void
.end method

.method public static reload(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$7;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$7;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static removeJavascriptInterface(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$51;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$51;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static removePermissionTrustDomain(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$39;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$39;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static removeSslExceptionDomain(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$41;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$41;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static removeUrlScheme(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$19;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$19;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V
    .locals 2

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewInterface;->_getUnityActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewInterface$53;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$53;-><init>(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setAllowAutoPlay(Z)V
    .locals 0

    invoke-static {p0}, Lcom/onevcat/uniwebview/UniWebView;->setAllowAutoPlay(Z)V

    return-void
.end method

.method public static setAllowHTTPAuthPopUpWindow(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$47;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$47;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setAllowJavaScriptOpenWindow(Z)V
    .locals 0

    invoke-static {p0}, Lcom/onevcat/uniwebview/UniWebView;->setAllowJavaScriptOpenWindow(Z)V

    return-void
.end method

.method public static setBackButtonEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$42;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$42;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setBackgroundColor(Ljava/lang/String;FFFF)V
    .locals 7

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$24;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/onevcat/uniwebview/UniWebViewInterface$24;-><init>(Ljava/lang/String;FFFF)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setBlockNetworkImageWhenPageStarted(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$4;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$4;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setBouncesEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$36;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$36;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setCalloutEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$48;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$48;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setCookie(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/onevcat/uniwebview/UniWebView;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setDefaultVideoPosterColor(Ljava/lang/String;FFFF)V
    .locals 7

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$25;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/onevcat/uniwebview/UniWebViewInterface$25;-><init>(Ljava/lang/String;FFFF)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setFrame(Ljava/lang/String;IIII)V
    .locals 7

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$10;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/onevcat/uniwebview/UniWebViewInterface$10;-><init>(Ljava/lang/String;IIII)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setHeaderField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$20;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$20;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setHorizontalScrollBarEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$34;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$34;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setImmersiveModeEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$45;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$45;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setJavaScriptEnabled(Z)V
    .locals 0

    invoke-static {p0}, Lcom/onevcat/uniwebview/UniWebView;->setJavaScriptEnabled(Z)V

    return-void
.end method

.method public static setJumpAble(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$52;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$52;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setLoadWithOverviewMode(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$44;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$44;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setLogLevel(I)V
    .locals 0

    return-void
.end method

.method public static setOpenLinksInExternalBrowser(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$33;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$33;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setPosition(Ljava/lang/String;II)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$11;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$11;-><init>(Ljava/lang/String;II)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setShowSpinnerWhileLoading(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$27;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$27;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setSize(Ljava/lang/String;II)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$12;

    invoke-direct {v0, p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewInterface$12;-><init>(Ljava/lang/String;II)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setSpinnerText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$28;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$28;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setUseWideViewPort(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$43;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$43;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setUserAgent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$21;

    invoke-direct {v0, p0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$21;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setVerticalScrollBarEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$35;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$35;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setWebContentsDebuggingEnabled(Z)V
    .locals 2

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$46;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$46;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    return-void
.end method

.method public static setWebViewAlpha(Ljava/lang/String;F)V
    .locals 2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->getUniWebViewDialog(Ljava/lang/String;)Lcom/onevcat/uniwebview/UniWebViewDialog;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setWebViewAlpha(FZ)V

    :cond_1
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$26;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$26;-><init>(Ljava/lang/String;F)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static setZoomEnabled(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$37;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$37;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static show(Ljava/lang/String;ZIFLjava/lang/String;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v9, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v9, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v10, v1, [Z

    aput-boolean v0, v10, v0

    new-instance v11, Lcom/onevcat/uniwebview/UniWebViewInterface$13;

    move-object v1, v11

    move-object v2, p0

    move-object v3, v10

    move v4, p1

    move v5, p2

    move v6, p3

    move-object/from16 v7, p4

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lcom/onevcat/uniwebview/UniWebViewInterface$13;-><init>(Ljava/lang/String;[ZZIFLjava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v11}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x64

    invoke-virtual {v9, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    aget-boolean v0, v10, v0

    :cond_1
    :goto_0
    return v0
.end method

.method public static showWebViewDialog(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$49;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$49;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static stop(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$8;

    invoke-direct {v0, p0, p0}, Lcom/onevcat/uniwebview/UniWebViewInterface$8;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewInterface;->runSafelyOnUiThread(Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;)V

    :cond_1
    :goto_0
    return-void
.end method
