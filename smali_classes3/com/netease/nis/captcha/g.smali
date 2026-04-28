.class public Lcom/netease/nis/captcha/g;
.super Ljava/lang/Object;
.source "JsCallback.java"


# static fields
.field private static final a:Landroid/os/Handler;


# instance fields
.field private final b:Lcom/netease/nis/captcha/Captcha;

.field private final c:Landroid/content/Context;

.field private final d:Lcom/netease/nis/captcha/a;

.field private final e:Lcom/netease/nis/captcha/CaptchaConfiguration;

.field private final f:Lcom/netease/nis/captcha/CaptchaListener;

.field private final g:Lcom/netease/nis/captcha/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/netease/nis/captcha/g;->c:Landroid/content/Context;

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->c()Lcom/netease/nis/captcha/a;

    move-result-object v0

    iput-object v0, p0, Lcom/netease/nis/captcha/g;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->b()Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object v0

    iput-object v0, p0, Lcom/netease/nis/captcha/g;->e:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    iput-object v0, p0, Lcom/netease/nis/captcha/g;->f:Lcom/netease/nis/captcha/CaptchaListener;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->d()Lcom/netease/nis/captcha/c;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/g;->g:Lcom/netease/nis/captcha/c;

    return-void
.end method

.method static synthetic a(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/a;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->d:Lcom/netease/nis/captcha/a;

    return-object p0
.end method

.method private a()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->d()Lcom/netease/nis/captcha/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/g;->g:Lcom/netease/nis/captcha/c;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v1, Lcom/netease/nis/captcha/g$g;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/g$g;-><init>(Lcom/netease/nis/captcha/g;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/Captcha;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    return-object p0
.end method

.method private b()V
    .locals 2

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v1, Lcom/netease/nis/captcha/g$e;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/g$e;-><init>(Lcom/netease/nis/captcha/g;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic c(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaListener;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->f:Lcom/netease/nis/captcha/CaptchaListener;

    return-object p0
.end method

.method private c()V
    .locals 2

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v1, Lcom/netease/nis/captcha/g$f;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/g$f;-><init>(Lcom/netease/nis/captcha/g;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic d(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/c;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->g:Lcom/netease/nis/captcha/c;

    return-object p0
.end method

.method static synthetic e(Lcom/netease/nis/captcha/g;)Lcom/netease/nis/captcha/CaptchaConfiguration;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->e:Lcom/netease/nis/captcha/CaptchaConfiguration;

    return-object p0
.end method

.method static synthetic f(Lcom/netease/nis/captcha/g;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/g;->c:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public onBeforeClose()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v1, Lcom/netease/nis/captcha/g$d;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/g$d;-><init>(Lcom/netease/nis/captcha/g;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v1, Lcom/netease/nis/captcha/g$c;

    invoke-direct {v1, p0, p1}, Lcom/netease/nis/captcha/g$c;-><init>(Lcom/netease/nis/captcha/g;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onReady(IILjava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    iget-wide v2, v2, Lcom/netease/nis/captcha/Captcha;->g:J

    sub-long/2addr v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u52a0\u8f7d\u603b\u8017\u65f6\u4e3a:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onReady is callback\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5bbd\u5ea6\u4e3a\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u9ad8\u5ea6\u4e3a\uff1a"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u65f6\u95f4\u6233"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    invoke-static {}, Lcom/netease/nis/captcha/i;->c()Lcom/netease/nis/captcha/i;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/netease/nis/captcha/i;->a(J)V

    invoke-static {}, Lcom/netease/nis/captcha/i;->c()Lcom/netease/nis/captcha/i;

    move-result-object p1

    invoke-virtual {p1}, Lcom/netease/nis/captcha/i;->d()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->a()V

    iget-object p1, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->e()Z

    move-result p1

    if-nez p1, :cond_0

    const-string/jumbo p1, "true"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->b()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->c()V

    :cond_0
    return-void
.end method

.method public onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const/4 v1, 0x2

    aput-object p3, v0, v1

    const/4 v1, 0x3

    aput-object p4, v0, v1

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const/4 v1, 0x5

    aput-object p6, v0, v1

    const-string/jumbo v1, "result=%s validate =%s msg =%s next=%s errorCode=%s errorMsg=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string/jumbo v1, "true"

    if-nez v0, :cond_1

    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->b()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->c()V

    goto :goto_0

    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/g;->b:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->j()V

    sget-object v0, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v2, Lcom/netease/nis/captcha/g$a;

    invoke-direct {v2, p0}, Lcom/netease/nis/captcha/g$a;-><init>(Lcom/netease/nis/captcha/g;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    sget-object p4, Lcom/netease/nis/captcha/g;->a:Landroid/os/Handler;

    new-instance v7, Lcom/netease/nis/captcha/g$b;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p5

    move-object v5, p6

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/netease/nis/captcha/g$b;-><init>(Lcom/netease/nis/captcha/g;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    invoke-direct {p0}, Lcom/netease/nis/captcha/g;->a()V

    return-void
.end method
