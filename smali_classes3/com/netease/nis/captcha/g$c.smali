.class Lcom/netease/nis/captcha/g$c;
.super Ljava/lang/Object;
.source "JsCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/g;->onError(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/netease/nis/captcha/g;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/g;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    iput-object p2, p0, Lcom/netease/nis/captcha/g$c;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onError is callback"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/netease/nis/captcha/g$c;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "%s"

    invoke-static {v2, v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->dismiss()V

    :cond_1
    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->d(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/c;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->e(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object v0

    iget-boolean v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->F:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->d(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/c;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->d(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/c;->show()V

    :cond_2
    iget-object v0, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->d(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/c;

    move-result-object v0

    sget v2, Lcom/netease/nis/captcha/R$string;->yd_tip_load_failed:I

    invoke-virtual {v0, v2}, Lcom/netease/nis/captcha/c;->c(I)V

    :cond_3
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/g$c;->a:Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "code"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "message"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v3}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v3}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v3

    invoke-interface {v3, v2, v0}, Lcom/netease/nis/captcha/CaptchaListener;->onError(ILjava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/netease/nis/captcha/g$c;->a:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v1}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/netease/nis/captcha/g$c;->b:Lcom/netease/nis/captcha/g;

    invoke-static {v1}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x7d0

    invoke-interface {v1, v2, v0}, Lcom/netease/nis/captcha/CaptchaListener;->onError(ILjava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
