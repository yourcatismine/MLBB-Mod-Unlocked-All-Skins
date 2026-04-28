.class Lcom/moba/sdk/captcha/CaptchaManager$1;
.super Ljava/lang/Object;
.source "CaptchaManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/sdk/captcha/CaptchaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/sdk/captcha/CaptchaManager;


# direct methods
.method constructor <init>(Lcom/moba/sdk/captcha/CaptchaManager;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1;->this$0:Lcom/moba/sdk/captcha/CaptchaManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;
    .locals 0

    iget-object p0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1;->this$0:Lcom/moba/sdk/captcha/CaptchaManager;

    return-object p0
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    :try_start_0
    invoke-static {p2}, Lcom/moba/sdk/captcha/ICaptchaInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/moba/sdk/captcha/ICaptchaInterface;

    move-result-object p1

    new-instance p2, Lcom/moba/sdk/captcha/CaptchaManager$1$1;

    invoke-direct {p2, p0}, Lcom/moba/sdk/captcha/CaptchaManager$1$1;-><init>(Lcom/moba/sdk/captcha/CaptchaManager$1;)V

    invoke-interface {p1, p2}, Lcom/moba/sdk/captcha/ICaptchaInterface;->setCallbackInterface(Lcom/moba/sdk/captcha/ICallbackInterface;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    sget-object p1, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    const-string v0, "onServiceDisconnected"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
