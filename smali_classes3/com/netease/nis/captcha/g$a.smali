.class Lcom/netease/nis/captcha/g$a;
.super Ljava/lang/Object;
.source "JsCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/g;->onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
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

    iput-object p1, p0, Lcom/netease/nis/captcha/g$a;->a:Lcom/netease/nis/captcha/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/g$a;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/g$a;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->dismiss()V

    iget-object v0, p0, Lcom/netease/nis/captcha/g$a;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;

    move-result-object v0

    sget-object v1, Lcom/netease/nis/captcha/b;->d:Lcom/netease/nis/captcha/b;

    iput-object v1, v0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/g$a;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    sget-object v1, Lcom/netease/nis/captcha/Captcha$CloseType;->VERIFY_SUCCESS_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    invoke-interface {v0, v1}, Lcom/netease/nis/captcha/CaptchaListener;->onClose(Lcom/netease/nis/captcha/Captcha$CloseType;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
