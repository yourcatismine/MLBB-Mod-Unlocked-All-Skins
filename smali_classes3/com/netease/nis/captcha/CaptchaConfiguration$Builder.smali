.class public Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
.super Ljava/lang/Object;
.source "CaptchaConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/netease/nis/captcha/CaptchaConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private apiServer:Ljava/lang/String;

.field private backgroundDimAmount:F

.field private canUpload:Z

.field private captchaId:Ljava/lang/String;

.field private debug:Z

.field private dialogStyle:Ljava/lang/String;

.field private disableFocus:Z

.field private errorIconUrl:Ljava/lang/String;

.field private extraData:Ljava/lang/String;

.field private failedMaxRetryCount:I

.field private height:I

.field private isCloseButtonBottom:Z

.field private isHideCloseButton:Z

.field private isIpv6:Z

.field private isKeyCodeBackEnable:Z

.field private isMourningDay:Z

.field private isOpenPreLoad:Z

.field private isShowInnerClose:Z

.field private isShowLoading:Z

.field private isTouchOutsideDisappear:Z

.field private isUsedDefaultFallback:Z

.field private langType:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

.field private listener:Lcom/netease/nis/captcha/CaptchaListener;

.field private loadingAnimResId:I

.field private loadingText:Ljava/lang/String;

.field private loadingTextId:I

.field private mWmApiServer:Ljava/lang/String;

.field private mWmConfigServer:Ljava/lang/String;

.field private mWmStaticServer:Ljava/lang/String;

.field private movingIconUrl:Ljava/lang/String;

.field private protocol:Ljava/lang/String;

.field private radius:I

.field private refreshInterval:I

.field private size:Ljava/lang/String;

.field private startIconUrl:Ljava/lang/String;

.field private staticServer:Ljava/lang/String;

.field private theme:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

.field private timeout:J

.field private uiParamsJson:Ljava/lang/String;

.field private width:I

.field private xCoordinate:I

.field private yCoordinate:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;->LANG_DEFAULT:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    iput-object v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->langType:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    sget-object v0, Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;->LIGHT:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    iput-object v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->theme:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    const-wide/16 v0, 0x2710

    iput-wide v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->timeout:J

    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->backgroundDimAmount:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->xCoordinate:I

    iput v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->yCoordinate:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->width:I

    iput v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->height:I

    iput-boolean v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isHideCloseButton:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isTouchOutsideDisappear:Z

    iput-boolean v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isKeyCodeBackEnable:Z

    iput-boolean v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isUsedDefaultFallback:Z

    const/4 v2, 0x3

    iput v2, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->failedMaxRetryCount:I

    iput-boolean v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowLoading:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isMourningDay:Z

    iput-boolean v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->canUpload:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->disableFocus:Z

    const/16 v1, 0x12c

    iput v1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->refreshInterval:I

    iput-boolean v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isOpenPreLoad:Z

    return-void
.end method

.method static synthetic access$000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->captchaId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->langType:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaListener;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->listener:Lcom/netease/nis/captcha/CaptchaListener;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->timeout:J

    return-wide v0
.end method

.method static synthetic access$1200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isHideCloseButton:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isTouchOutsideDisappear:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isKeyCodeBackEnable:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isUsedDefaultFallback:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->failedMaxRetryCount:I

    return p0
.end method

.method static synthetic access$1700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->protocol:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->apiServer:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->staticServer:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->theme:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isIpv6:Z

    return p0
.end method

.method static synthetic access$2100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmConfigServer:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmApiServer:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmStaticServer:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingText:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingTextId:I

    return p0
.end method

.method static synthetic access$2600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingAnimResId:I

    return p0
.end method

.method static synthetic access$2700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->extraData:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->size:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isCloseButtonBottom:Z

    return p0
.end method

.method static synthetic access$300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)F
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->backgroundDimAmount:F

    return p0
.end method

.method static synthetic access$3000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowLoading:Z

    return p0
.end method

.method static synthetic access$3100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isMourningDay:Z

    return p0
.end method

.method static synthetic access$3200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->dialogStyle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->radius:I

    return p0
.end method

.method static synthetic access$3400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->disableFocus:Z

    return p0
.end method

.method static synthetic access$3500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->refreshInterval:I

    return p0
.end method

.method static synthetic access$3600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowInnerClose:Z

    return p0
.end method

.method static synthetic access$3700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->canUpload:Z

    return p0
.end method

.method static synthetic access$3800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->uiParamsJson:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isOpenPreLoad:Z

    return p0
.end method

.method static synthetic access$400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->startIconUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->debug:Z

    return p0
.end method

.method static synthetic access$500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->movingIconUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->errorIconUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->xCoordinate:I

    return p0
.end method

.method static synthetic access$800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->yCoordinate:I

    return p0
.end method

.method static synthetic access$900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->width:I

    return p0
.end method


# virtual methods
.method public apiServer(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->apiServer:Ljava/lang/String;

    return-object p0
.end method

.method public backgroundDimAmount(F)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->backgroundDimAmount:F

    return-object p0
.end method

.method public build(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaConfiguration;
    .locals 1

    new-instance v0, Lcom/netease/nis/captcha/CaptchaConfiguration;

    invoke-direct {v0, p1, p0}, Lcom/netease/nis/captcha/CaptchaConfiguration;-><init>(Landroid/content/Context;Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)V

    return-object v0
.end method

.method public canUpload(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->canUpload:Z

    return-object p0
.end method

.method public captchaId(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->captchaId:Ljava/lang/String;

    return-object p0
.end method

.method public controlBarImageUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->startIconUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->movingIconUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->errorIconUrl:Ljava/lang/String;

    return-object p0
.end method

.method public debug(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->debug:Z

    return-object p0
.end method

.method public extraData(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->extraData:Ljava/lang/String;

    return-object p0
.end method

.method public failedMaxRetryCount(I)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->failedMaxRetryCount:I

    return-object p0
.end method

.method public hideCloseButton(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isHideCloseButton:Z

    return-object p0
.end method

.method public ipv6(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isIpv6:Z

    return-object p0
.end method

.method public isCloseButtonBottom(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isCloseButtonBottom:Z

    return-object p0
.end method

.method public isDisableFocus(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->disableFocus:Z

    return-object p0
.end method

.method public isMourningDay(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isMourningDay:Z

    return-object p0
.end method

.method public isShowInnerClose(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowInnerClose:Z

    return-object p0
.end method

.method public isShowLoading(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isShowLoading:Z

    return-object p0
.end method

.method public keyCodeBackEnable(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isKeyCodeBackEnable:Z

    return-object p0
.end method

.method public languageType(Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->langType:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    return-object p0
.end method

.method public listener(Lcom/netease/nis/captcha/CaptchaListener;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->listener:Lcom/netease/nis/captcha/CaptchaListener;

    return-object p0
.end method

.method public loadingAnimResId(I)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingAnimResId:I

    return-object p0
.end method

.method public loadingText(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingText:Ljava/lang/String;

    return-object p0
.end method

.method public loadingTextId(I)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->loadingTextId:I

    return-object p0
.end method

.method public openPreLoad(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isOpenPreLoad:Z

    return-object p0
.end method

.method public position(II)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->xCoordinate:I

    iput p2, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->yCoordinate:I

    return-object p0
.end method

.method public position(IIII)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->xCoordinate:I

    iput p2, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->yCoordinate:I

    iput p3, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->width:I

    iput p4, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->height:I

    return-object p0
.end method

.method public protocol(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 2

    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->protocol:Ljava/lang/String;

    return-object p0
.end method

.method public setDialogStyle(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->dialogStyle:Ljava/lang/String;

    return-object p0
.end method

.method public setRadius(I)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->radius:I

    return-object p0
.end method

.method public setRefreshInterval(I)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->refreshInterval:I

    return-object p0
.end method

.method public setUiParams(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->uiParamsJson:Ljava/lang/String;

    return-object p0
.end method

.method public size(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 1

    const-string/jumbo v0, "small"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "medium"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "large"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "x-large"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->size:Ljava/lang/String;

    :cond_1
    return-object p0
.end method

.method public staticServer(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->staticServer:Ljava/lang/String;

    return-object p0
.end method

.method public theme(Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->theme:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    return-object p0
.end method

.method public timeout(J)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-wide p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->timeout:J

    return-object p0
.end method

.method public touchOutsideDisappear(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isTouchOutsideDisappear:Z

    return-object p0
.end method

.method public useDefaultFallback(Z)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->isUsedDefaultFallback:Z

    return-object p0
.end method

.method public wmApiServer(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmApiServer:Ljava/lang/String;

    return-object p0
.end method

.method public wmConfigServer(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmConfigServer:Ljava/lang/String;

    return-object p0
.end method

.method public wmStaticServer(Ljava/lang/String;)Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->mWmStaticServer:Ljava/lang/String;

    return-object p0
.end method
