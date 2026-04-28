.class public Lcom/moba/sdk/captcha/CaptchaActivity;
.super Landroid/app/Activity;
.source "CaptchaActivity.java"


# static fields
.field public static TAG:Ljava/lang/String; = "CaptchaActivity"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dismissSystemBar(Z)V
    .locals 2

    invoke-direct {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getSDKVersionNumber()I

    move-result v0

    const/16 v1, 0x13

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_1
    invoke-virtual {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    invoke-direct {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getSystemUiVisibility()I

    move-result v1

    if-ne v1, v0, :cond_2

    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private getSDKVersionNumber()I
    .locals 1

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getSystemUiVisibility()I
    .locals 1

    const/16 v0, 0x1706

    return v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sget p1, Lcom/moba/sdk/captcha/R$layout;->activity_captcha:I

    invoke-virtual {p0, p1}, Lcom/moba/sdk/captcha/CaptchaActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/moba/sdk/captcha/CaptchaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "captchaId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "hideCloseButton"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    const-string v0, "touchOutsideDisappear"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    const-string v0, "keyCodeBackEnable"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v6

    const-string v0, "ipv6"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v7

    invoke-static {}, Lcom/moba/sdk/captcha/CaptchaHelper;->getInstance()Lcom/moba/sdk/captcha/CaptchaHelper;

    move-result-object v1

    move-object v2, p0

    invoke-virtual/range {v1 .. v7}, Lcom/moba/sdk/captcha/CaptchaHelper;->showCaptcha(Landroid/app/Activity;Ljava/lang/String;ZZZZ)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    invoke-static {}, Lcom/moba/sdk/captcha/CaptchaHelper;->getInstance()Lcom/moba/sdk/captcha/CaptchaHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->destroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/moba/sdk/captcha/CaptchaActivity;->dismissSystemBar(Z)V

    return-void
.end method
