.class Lcom/netease/nis/captcha/g$b;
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
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lcom/netease/nis/captcha/g;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/g;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/g$b;->f:Lcom/netease/nis/captcha/g;

    iput-object p2, p0, Lcom/netease/nis/captcha/g$b;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/netease/nis/captcha/g$b;->b:Ljava/lang/String;

    iput p4, p0, Lcom/netease/nis/captcha/g$b;->c:I

    iput-object p5, p0, Lcom/netease/nis/captcha/g$b;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/netease/nis/captcha/g$b;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/g$b;->f:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/g$b;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/netease/nis/captcha/g$b;->b:Ljava/lang/String;

    iget v3, p0, Lcom/netease/nis/captcha/g$b;->c:I

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/netease/nis/captcha/g$b;->d:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/netease/nis/captcha/g$b;->e:Ljava/lang/String;

    :goto_0
    invoke-interface {v0, v1, v2, v3}, Lcom/netease/nis/captcha/CaptchaListener;->onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
