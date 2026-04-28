.class public Lcom/netease/nis/captcha/Captcha;
.super Ljava/lang/Object;
.source "Captcha.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/netease/nis/captcha/Captcha$CloseType;
    }
.end annotation


# static fields
.field public static final NO_NETWORK:I = 0x7d1

.field public static final SDK_INTERNAL_ERROR:I = 0x7d0

.field public static final SDK_VERSION:Ljava/lang/String; = "3.5.9.1"

.field private static volatile a:Lcom/netease/nis/captcha/Captcha; = null

.field public static isAllowedUploadInfo:Z = true


# instance fields
.field private b:Lcom/netease/nis/captcha/CaptchaConfiguration;

.field private c:Lcom/netease/nis/captcha/c;

.field private d:Lcom/netease/nis/captcha/a;

.field private e:Z

.field private f:Z

.field protected g:J

.field protected h:Lcom/netease/nis/captcha/b;

.field private i:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/netease/nis/captcha/b;->a:Lcom/netease/nis/captcha/b;

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->i:Z

    return-void
.end method

.method static synthetic a(Lcom/netease/nis/captcha/Captcha;)Lcom/netease/nis/captcha/CaptchaConfiguration;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    return-object p0
.end method

.method private a()V
    .locals 5

    const-string/jumbo v0, "\u4e0d\u5b58\u5728\u8eab\u4efd\u8bc1\u68c0\u6d4bsdk\u7248\u672c\u5b57\u6bb5"

    const-string v1, "SDK_VERSION"

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.netease.nis.alivedetected.AliveDetector"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    const-string v4, "3.1.7"

    invoke-virtual {v4, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/RuntimeException;

    const-string/jumbo v4, "\u9879\u76ee\u4e2d\u63a5\u5165\u7684\u6d3b\u4f53\u68c0\u6d4bsdk\u7248\u672c\u4f4e\u4e8e3.1.7\uff0c\u8bf7\u8054\u7cfb\u5ba2\u670d\u5e76\u5347\u7ea7\u7248\u672c"

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string/jumbo v3, "\u4e0d\u5b58\u5728\u6d3b\u4f53\u68c0\u6d4bsdk\u7248\u672c\u5b57\u6bb5"

    invoke-static {v3}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string/jumbo v3, "\u4e0d\u5b58\u5728\u6d3b\u4f53\u68c0\u6d4bsdk"

    invoke-static {v3}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    const-string/jumbo v3, "\u4e0d\u5b58\u5728\u6d3b\u4f53sdk\u7248\u672c\u5b57\u6bb5"

    invoke-static {v3}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    :cond_1
    :goto_0
    :try_start_1
    const-string v3, "com.netease.nis.ocr.OcrScanner"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    const-string v2, "1.1.3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_2

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "\u9879\u76ee\u4e2d\u63a5\u5165\u7684\u8eab\u4efd\u8bc1\u68c0\u6d4bsdk\u7248\u672c\u4f4e\u4e8e1.1.3\uff0c\u8bf7\u8054\u7cfb\u5ba2\u670d\u5e76\u5347\u7ea7\u7248\u672c"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_3

    :catch_3
    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    goto :goto_1

    :catch_4
    const-string/jumbo v0, "\u4e0d\u5b58\u5728\u8eab\u4efd\u8bc1\u68c0\u6d4bsdk"

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    goto :goto_1

    :catch_5
    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private a(Lcom/netease/nis/captcha/CaptchaConfiguration;)V
    .locals 1

    if-eqz p1, :cond_3

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    if-eqz p1, :cond_1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Context must be activity type !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Context cannot be null !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "CaptchaListener cannot be null !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "CaptchaConfiguration cannot be null !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Lcom/netease/nis/captcha/Captcha;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/Captcha;->f:Z

    return p1
.end method

.method static synthetic b(Lcom/netease/nis/captcha/Captcha;)Lcom/netease/nis/captcha/a;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    return-object p0
.end method

.method static synthetic c(Lcom/netease/nis/captcha/Captcha;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/Captcha;->e:Z

    return p0
.end method

.method private g()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/netease/nis/captcha/Captcha$b;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/Captcha$b;-><init>(Lcom/netease/nis/captcha/Captcha;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/netease/nis/captcha/Captcha$c;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/Captcha$c;-><init>(Lcom/netease/nis/captcha/Captcha;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_1
    return-void
.end method

.method public static getInstance()Lcom/netease/nis/captcha/Captcha;
    .locals 2

    sget-object v0, Lcom/netease/nis/captcha/Captcha;->a:Lcom/netease/nis/captcha/Captcha;

    if-nez v0, :cond_1

    const-class v0, Lcom/netease/nis/captcha/Captcha;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/netease/nis/captcha/Captcha;->a:Lcom/netease/nis/captcha/Captcha;

    if-nez v1, :cond_0

    new-instance v1, Lcom/netease/nis/captcha/Captcha;

    invoke-direct {v1}, Lcom/netease/nis/captcha/Captcha;-><init>()V

    sput-object v1, Lcom/netease/nis/captcha/Captcha;->a:Lcom/netease/nis/captcha/Captcha;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/netease/nis/captcha/Captcha;->a:Lcom/netease/nis/captcha/Captcha;

    return-object v0
.end method

.method private k()V
    .locals 4

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/netease/nis/captcha/c;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v2, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    iget-boolean v3, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->E:Z

    iget-boolean v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->G:Z

    invoke-direct {v0, v2, v3, v1}, Lcom/netease/nis/captcha/c;-><init>(Landroid/content/Context;ZZ)V

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/netease/nis/captcha/c;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->A:I

    invoke-virtual {v0, v1}, Lcom/netease/nis/captcha/c;->b(I)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->B:I

    invoke-virtual {v0, v1}, Lcom/netease/nis/captcha/c;->a(I)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-boolean v1, v1, Lcom/netease/nis/captcha/CaptchaConfiguration;->o:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    new-instance v1, Lcom/netease/nis/captcha/Captcha$a;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/Captcha$a;-><init>(Lcom/netease/nis/captcha/Captcha;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/c;->show()V

    sget-object v0, Lcom/netease/nis/captcha/b;->b:Lcom/netease/nis/captcha/b;

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;

    :cond_0
    return-void
.end method


# virtual methods
.method b()Lcom/netease/nis/captcha/CaptchaConfiguration;
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    return-object v0
.end method

.method c()Lcom/netease/nis/captcha/a;
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    return-object v0
.end method

.method public changeDialogLayout()V
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/netease/nis/captcha/Captcha;->i()V

    :cond_0
    return-void
.end method

.method d()Lcom/netease/nis/captcha/c;
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    return-object v0
.end method

.method public destroy()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/c;->dismiss()V

    :cond_0
    iput-object v1, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    :cond_1
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->dismiss()V

    :cond_2
    iput-object v1, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    :cond_3
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_4

    iput-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    :cond_4
    return-void
.end method

.method public dismissAllDialog()V
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/c;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->dismiss()V

    :cond_1
    return-void
.end method

.method e()Z
    .locals 1

    iget-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->f:Z

    return v0
.end method

.method f()V
    .locals 2

    iget-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->i:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    :cond_1
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_2

    new-instance v0, Lcom/netease/nis/captcha/a;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    invoke-direct {v0, v1}, Lcom/netease/nis/captcha/a;-><init>(Lcom/netease/nis/captcha/CaptchaConfiguration;)V

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->g()V

    :cond_2
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->e()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/Captcha;->g()V

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->f:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->i:Z

    return-void
.end method

.method h()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/netease/nis/captcha/a;

    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    invoke-direct {v0, v1}, Lcom/netease/nis/captcha/a;-><init>(Lcom/netease/nis/captcha/CaptchaConfiguration;)V

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->g()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->i:Z

    :cond_0
    return-void
.end method

.method protected i()V
    .locals 0

    invoke-virtual {p0}, Lcom/netease/nis/captcha/Captcha;->f()V

    return-void
.end method

.method public init(Lcom/netease/nis/captcha/CaptchaConfiguration;)Lcom/netease/nis/captcha/Captcha;
    .locals 3

    invoke-direct {p0, p1}, Lcom/netease/nis/captcha/Captcha;->a(Lcom/netease/nis/captcha/CaptchaConfiguration;)V

    invoke-direct {p0}, Lcom/netease/nis/captcha/Captcha;->a()V

    iput-object p1, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    invoke-virtual {p0}, Lcom/netease/nis/captcha/Captcha;->h()V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v1, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    sget-object v2, Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;->LANG_DEFAULT:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    if-eq v1, v2, :cond_0

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/netease/nis/captcha/d;->a(Landroid/content/Context;Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;)V

    :cond_0
    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->M:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/netease/nis/captcha/e;->c()Lcom/netease/nis/captcha/e;

    move-result-object v0

    iget-object v1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v2, v2, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/netease/nis/captcha/e;->a(Ljava/lang/String;Landroid/content/Context;)V

    :cond_1
    sget-object v0, Lcom/netease/nis/captcha/b;->a:Lcom/netease/nis/captcha/b;

    iput-object v0, p0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->M:Z

    sput-boolean v0, Lcom/netease/nis/captcha/Captcha;->isAllowedUploadInfo:Z

    invoke-static {}, Lcom/netease/nis/captcha/i;->c()Lcom/netease/nis/captcha/i;

    move-result-object v0

    iget-object p1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/netease/nis/captcha/i;->a(Ljava/lang/String;)V

    return-object p0
.end method

.method j()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->e:Z

    return-void
.end method

.method public validate()V
    .locals 5

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    if-eqz v0, :cond_7

    iget-object v1, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/netease/nis/captcha/Captcha;->h:Lcom/netease/nis/captcha/b;

    sget-object v2, Lcom/netease/nis/captcha/b;->c:Lcom/netease/nis/captcha/b;

    if-ne v1, v2, :cond_2

    iget-boolean v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->L:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->d:Lcom/netease/nis/captcha/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/netease/nis/captcha/a;->show()V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    invoke-interface {v0}, Lcom/netease/nis/captcha/CaptchaListener;->onCaptchaShow()V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/netease/nis/captcha/Captcha;->g:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-lez v4, :cond_6

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/netease/nis/captcha/d;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-boolean v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->F:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/netease/nis/captcha/Captcha;->k()V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->c:Lcom/netease/nis/captcha/c;

    sget v1, Lcom/netease/nis/captcha/R$string;->yd_tip_no_network:I

    invoke-virtual {v0, v1}, Lcom/netease/nis/captcha/c;->c(I)V

    :cond_3
    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    const/16 v1, 0x7d1

    const-string v2, "no network,please check your network"

    invoke-interface {v0, v1, v2}, Lcom/netease/nis/captcha/CaptchaListener;->onError(ILjava/lang/String;)V

    return-void

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/netease/nis/captcha/Captcha;->g:J

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-boolean v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->F:Z

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/netease/nis/captcha/Captcha;->k()V

    :cond_5
    invoke-virtual {p0}, Lcom/netease/nis/captcha/Captcha;->f()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/netease/nis/captcha/Captcha;->e:Z

    goto :goto_0

    :cond_6
    const-string/jumbo v0, "\u4e24\u6b21validate\u95f4\u9694\u5c0f\u4e8e1s"

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/Captcha;->b:Lcom/netease/nis/captcha/CaptchaConfiguration;

    iget-object v0, v0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    sget-object v1, Lcom/netease/nis/captcha/Captcha$CloseType;->VALIDATE_QUICK_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    invoke-interface {v0, v1}, Lcom/netease/nis/captcha/CaptchaListener;->onClose(Lcom/netease/nis/captcha/Captcha$CloseType;)V

    :cond_7
    :goto_0
    return-void
.end method
