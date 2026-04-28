.class Lcom/moba/sdk/captcha/CaptchaHelper$1;
.super Ljava/lang/Object;
.source "CaptchaHelper.java"

# interfaces
.implements Lcom/netease/nis/captcha/CaptchaListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/sdk/captcha/CaptchaHelper;->showCaptcha(Landroid/app/Activity;Ljava/lang/String;ZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/sdk/captcha/CaptchaHelper;


# direct methods
.method constructor <init>(Lcom/moba/sdk/captcha/CaptchaHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptchaShow()V
    .locals 2

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/sdk/captcha/ICallbackInterface;->onCaptchaShow()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public onClose(Lcom/netease/nis/captcha/Captcha$CloseType;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha$CloseType;->ordinal()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/moba/sdk/captcha/ICallbackInterface;->onClose(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/moba/sdk/captcha/ICallbackInterface;->onError(ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_0
    :goto_0
    return-void
.end method

.method public onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper$1;->this$0:Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaHelper;->access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/moba/sdk/captcha/ICallbackInterface;->onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_0
    :goto_0
    return-void
.end method
