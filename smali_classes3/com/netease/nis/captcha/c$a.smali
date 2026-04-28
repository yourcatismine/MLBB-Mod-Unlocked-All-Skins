.class Lcom/netease/nis/captcha/c$a;
.super Ljava/lang/Object;
.source "CaptchaTipDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/c;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/netease/nis/captcha/c;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/c;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    invoke-static {p1}, Lcom/netease/nis/captcha/c;->a(Lcom/netease/nis/captcha/c;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    invoke-static {p1}, Lcom/netease/nis/captcha/c;->b(Lcom/netease/nis/captcha/c;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/netease/nis/captcha/d;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    invoke-static {p1}, Lcom/netease/nis/captcha/c;->c(Lcom/netease/nis/captcha/c;)V

    iget-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    invoke-static {p1}, Lcom/netease/nis/captcha/c;->d(Lcom/netease/nis/captcha/c;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->f()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->i()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/netease/nis/captcha/c$a;->a:Lcom/netease/nis/captcha/c;

    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_no_network:I

    invoke-virtual {p1, v0}, Lcom/netease/nis/captcha/c;->c(I)V

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->b()Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->b()Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object p1

    iget-object p1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->b()Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object p1

    iget-object p1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    const/16 v0, 0x7d1

    const-string v1, "no network,please check your network"

    invoke-interface {p1, v0, v1}, Lcom/netease/nis/captcha/CaptchaListener;->onError(ILjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
