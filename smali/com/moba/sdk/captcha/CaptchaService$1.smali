.class Lcom/moba/sdk/captcha/CaptchaService$1;
.super Lcom/moba/sdk/captcha/ICaptchaInterface$Stub;
.source "CaptchaService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/sdk/captcha/CaptchaService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/sdk/captcha/CaptchaService;


# direct methods
.method constructor <init>(Lcom/moba/sdk/captcha/CaptchaService;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaService$1;->this$0:Lcom/moba/sdk/captcha/CaptchaService;

    invoke-direct {p0}, Lcom/moba/sdk/captcha/ICaptchaInterface$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public setCallbackInterface(Lcom/moba/sdk/captcha/ICallbackInterface;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {}, Lcom/moba/sdk/captcha/CaptchaHelper;->getInstance()Lcom/moba/sdk/captcha/CaptchaHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/moba/sdk/captcha/CaptchaHelper;->init(Lcom/moba/sdk/captcha/ICallbackInterface;)V

    return-void
.end method
