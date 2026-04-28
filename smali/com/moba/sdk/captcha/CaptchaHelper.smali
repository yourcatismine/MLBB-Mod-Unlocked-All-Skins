.class public Lcom/moba/sdk/captcha/CaptchaHelper;
.super Ljava/lang/Object;
.source "CaptchaHelper.java"


# static fields
.field public static TAG:Ljava/lang/String; = "CaptchaHelper"

.field private static volatile sInstance:Lcom/moba/sdk/captcha/CaptchaHelper;


# instance fields
.field private callbackInterface:Lcom/moba/sdk/captcha/ICallbackInterface;

.field private captcha:Lcom/netease/nis/captcha/Captcha;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper;->captcha:Lcom/netease/nis/captcha/Captcha;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/sdk/captcha/CaptchaHelper;)Lcom/moba/sdk/captcha/ICallbackInterface;
    .locals 0

    iget-object p0, p0, Lcom/moba/sdk/captcha/CaptchaHelper;->callbackInterface:Lcom/moba/sdk/captcha/ICallbackInterface;

    return-object p0
.end method

.method public static getInstance()Lcom/moba/sdk/captcha/CaptchaHelper;
    .locals 2

    sget-object v0, Lcom/moba/sdk/captcha/CaptchaHelper;->sInstance:Lcom/moba/sdk/captcha/CaptchaHelper;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/sdk/captcha/CaptchaHelper;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/sdk/captcha/CaptchaHelper;->sInstance:Lcom/moba/sdk/captcha/CaptchaHelper;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/sdk/captcha/CaptchaHelper;

    invoke-direct {v1}, Lcom/moba/sdk/captcha/CaptchaHelper;-><init>()V

    sput-object v1, Lcom/moba/sdk/captcha/CaptchaHelper;->sInstance:Lcom/moba/sdk/captcha/CaptchaHelper;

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
    sget-object v0, Lcom/moba/sdk/captcha/CaptchaHelper;->sInstance:Lcom/moba/sdk/captcha/CaptchaHelper;

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaHelper;->captcha:Lcom/netease/nis/captcha/Captcha;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/netease/nis/captcha/Captcha;->destroy()V

    :cond_0
    return-void
.end method

.method public init(Lcom/moba/sdk/captcha/ICallbackInterface;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaHelper;->callbackInterface:Lcom/moba/sdk/captcha/ICallbackInterface;

    return-void
.end method

.method public showCaptcha(Landroid/app/Activity;Ljava/lang/String;ZZZZ)V
    .locals 1

    new-instance v0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    invoke-direct {v0}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;-><init>()V

    invoke-virtual {v0, p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->captchaId(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowInnerClose(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->hideCloseButton(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    invoke-virtual {p2, p4}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->touchOutsideDisappear(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    invoke-virtual {p2, p5}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->keyCodeBackEnable(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    invoke-virtual {p2, p6}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->ipv6(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    new-instance p3, Lcom/moba/sdk/captcha/CaptchaHelper$1;

    invoke-direct {p3, p0}, Lcom/moba/sdk/captcha/CaptchaHelper$1;-><init>(Lcom/moba/sdk/captcha/CaptchaHelper;)V

    invoke-virtual {p2, p3}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->listener(Lcom/netease/nis/captcha/CaptchaListener;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->build(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaConfiguration;

    move-result-object p1

    invoke-static {}, Lcom/netease/nis/captcha/Captcha;->getInstance()Lcom/netease/nis/captcha/Captcha;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/netease/nis/captcha/Captcha;->init(Lcom/netease/nis/captcha/CaptchaConfiguration;)Lcom/netease/nis/captcha/Captcha;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaHelper;->captcha:Lcom/netease/nis/captcha/Captcha;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/Captcha;->validate()V

    return-void
.end method
