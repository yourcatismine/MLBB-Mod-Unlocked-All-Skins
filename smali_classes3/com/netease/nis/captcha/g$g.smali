.class Lcom/netease/nis/captcha/g$g;
.super Ljava/lang/Object;
.source "JsCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/g;->a()V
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

    iput-object p1, p0, Lcom/netease/nis/captcha/g$g;->a:Lcom/netease/nis/captcha/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/g$g;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->d()Lcom/netease/nis/captcha/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/g$g;->a:Lcom/netease/nis/captcha/g;

    invoke-static {v0}, Lcom/netease/nis/captcha/g;->b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->d()Lcom/netease/nis/captcha/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/c;->dismiss()V

    :cond_0
    return-void
.end method
