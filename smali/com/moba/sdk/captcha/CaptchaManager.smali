.class public Lcom/moba/sdk/captcha/CaptchaManager;
.super Ljava/lang/Object;
.source "CaptchaManager.java"


# static fields
.field public static TAG:Ljava/lang/String; = "CaptchaManager"

.field private static volatile sInstance:Lcom/moba/sdk/captcha/CaptchaManager;


# instance fields
.field private _activity:Landroid/app/Activity;

.field private _captchaListener:Lcom/netease/nis/captcha/CaptchaListener;

.field private _errorCode:I

.field private _isNative:Z

.field private mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, -0x3e8

    iput v0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_errorCode:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_isNative:Z

    new-instance v0, Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-direct {v0, p0}, Lcom/moba/sdk/captcha/CaptchaManager$1;-><init>(Lcom/moba/sdk/captcha/CaptchaManager;)V

    iput-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->mServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;
    .locals 0

    iget-object p0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_captchaListener:Lcom/netease/nis/captcha/CaptchaListener;

    return-object p0
.end method

.method static synthetic access$1(Lcom/moba/sdk/captcha/CaptchaManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_isNative:Z

    return p0
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moba/sdk/captcha/CaptchaManager;->onCaptchaValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3(ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/sdk/captcha/CaptchaManager;->onCaptchaError(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$4(Lcom/moba/sdk/captcha/CaptchaManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_errorCode:I

    return-void
.end method

.method static synthetic access$5(I)V
    .locals 0

    invoke-static {p0}, Lcom/moba/sdk/captcha/CaptchaManager;->onCaptchaClose(I)V

    return-void
.end method

.method static synthetic access$6(Lcom/moba/sdk/captcha/CaptchaManager;)I
    .locals 0

    iget p0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_errorCode:I

    return p0
.end method

.method static synthetic access$7()V
    .locals 0

    invoke-static {}, Lcom/moba/sdk/captcha/CaptchaManager;->onCaptchaCaptchaShow()V

    return-void
.end method

.method public static getInstance()Lcom/moba/sdk/captcha/CaptchaManager;
    .locals 2

    sget-object v0, Lcom/moba/sdk/captcha/CaptchaManager;->sInstance:Lcom/moba/sdk/captcha/CaptchaManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/sdk/captcha/CaptchaManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/sdk/captcha/CaptchaManager;->sInstance:Lcom/moba/sdk/captcha/CaptchaManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/sdk/captcha/CaptchaManager;

    invoke-direct {v1}, Lcom/moba/sdk/captcha/CaptchaManager;-><init>()V

    sput-object v1, Lcom/moba/sdk/captcha/CaptchaManager;->sInstance:Lcom/moba/sdk/captcha/CaptchaManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/sdk/captcha/CaptchaManager;->sInstance:Lcom/moba/sdk/captcha/CaptchaManager;

    return-object v0
.end method

.method private static native onCaptchaCaptchaShow()V
.end method

.method private static native onCaptchaClose(I)V
.end method

.method private static native onCaptchaError(ILjava/lang/String;)V
.end method

.method private static native onCaptchaValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method


# virtual methods
.method public bindNewService(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/moba/sdk/captcha/CaptchaService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object v0, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bindNewService: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public closeCaptcha()V
    .locals 0

    invoke-virtual {p0}, Lcom/moba/sdk/captcha/CaptchaManager;->unbindService()V

    return-void
.end method

.method public openCaptcha(Landroid/app/Activity;Ljava/util/HashMap;Lcom/netease/nis/captcha/CaptchaListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/netease/nis/captcha/CaptchaListener;",
            ")V"
        }
    .end annotation

    iput-object p3, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_captchaListener:Lcom/netease/nis/captcha/CaptchaListener;

    new-instance p3, Landroid/content/Intent;

    const-class v0, Lcom/moba/sdk/captcha/CaptchaActivity;

    invoke-direct {p3, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "captchaId"

    if-eqz p2, :cond_4

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    const-string v0, "isHideCloseButton"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    const-string v1, "hideCloseButton"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_1
    :goto_1
    const-string v0, "touchOutsideDisappear"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :try_start_1
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    nop

    :cond_2
    :goto_2
    const-string v0, "keyCodeBackEnable"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :try_start_2
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    nop

    :cond_3
    :goto_3
    const-string v0, "ipv6"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :try_start_3
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p3, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :cond_4
    const-string p2, "e97c361cdefd4e4db32fcb8d590ae44a"

    invoke-virtual {p3, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :catch_3
    :cond_5
    :goto_4
    invoke-virtual {p1, p3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/moba/sdk/captcha/CaptchaManager;->bindNewService(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_activity:Landroid/app/Activity;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_isNative:Z

    return-void
.end method

.method public openCaptchaNative(Landroid/app/Activity;Ljava/lang/String;ZZ)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/moba/sdk/captcha/CaptchaActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "captchaId"

    if-eqz p2, :cond_0

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string p2, ""

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    const-string p2, "hideCloseButton"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "touchOutsideDisappear"

    const/4 p3, 0x0

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "keyCodeBackEnable"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "ipv6"

    invoke-virtual {v0, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/moba/sdk/captcha/CaptchaManager;->bindNewService(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_activity:Landroid/app/Activity;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_isNative:Z

    return-void
.end method

.method public unbindService()V
    .locals 4

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_activity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/moba/sdk/captcha/CaptchaManager;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager;->_activity:Landroid/app/Activity;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unbindService: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
