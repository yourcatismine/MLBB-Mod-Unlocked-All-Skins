.class Lcom/netease/nis/captcha/g$f;
.super Ljava/lang/Object;
.source "JsCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/g;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/netease/nis/captcha/g;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/g;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->f(Lcom/netease/nis/captcha/g;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v1}, Lcom/netease/nis/captcha/g;->e(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object v1

    iget v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->e:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->d()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    const-string/jumbo v0, "\u663e\u793a\u9a8c\u8bc1\u7801\u89c6\u56fe"

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->d()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/netease/nis/captcha/CaptchaListener;->onCaptchaShow()V

    iget-object v0, p0, Lcom/netease/nis/captcha/g$f;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;

    move-result-object v0

    sget-object v1, Lcom/netease/nis/captcha/b;->c:Lcom/netease/nis/captcha/b;

    iput-object v1, v0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method
