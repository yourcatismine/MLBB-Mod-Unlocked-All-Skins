.class public Lcom/moba/sdk/captcha/CaptchaService;
.super Landroid/app/Service;
.source "CaptchaService.java"


# instance fields
.field private mBinder:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lcom/moba/sdk/captcha/CaptchaService$1;

    invoke-direct {v0, p0}, Lcom/moba/sdk/captcha/CaptchaService$1;-><init>(Lcom/moba/sdk/captcha/CaptchaService;)V

    iput-object v0, p0, Lcom/moba/sdk/captcha/CaptchaService;->mBinder:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    iget-object p1, p0, Lcom/moba/sdk/captcha/CaptchaService;->mBinder:Landroid/os/Binder;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
