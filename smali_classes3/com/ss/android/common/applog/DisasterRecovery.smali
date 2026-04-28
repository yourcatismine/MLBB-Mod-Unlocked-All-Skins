.class public Lcom/ss/android/common/applog/DisasterRecovery;
.super Ljava/lang/Object;
.source "DisasterRecovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;,
        Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;
    }
.end annotation


# static fields
.field private static final LIMIT_MAX_TIMES:I = 0xc

.field private static final SEND_LOG_INTERVAL_MINUTE_DEFAULT:I = 0x2


# instance fields
.field private mContext:Landroid/content/Context;

.field private mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

.field private mRatioDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mContext:Landroid/content/Context;

    new-instance p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;-><init>(Lcom/ss/android/common/applog/DisasterRecovery;Lcom/ss/android/common/applog/DisasterRecovery$1;)V

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    new-instance p1, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;

    invoke-direct {p1, p0}, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;-><init>(Lcom/ss/android/common/applog/DisasterRecovery;)V

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mRatioDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;

    return-void
.end method

.method static synthetic access$100(Lcom/ss/android/common/applog/DisasterRecovery;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mContext:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method checkRatioDowngrade(J)I
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mRatioDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;

    if-eqz v0, :cond_0

    invoke-static {v0, p1, p2}, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->access$300(Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;J)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public handleException(I[Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->handleException(I[Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public handleSuccess(I[Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    invoke-virtual {v0, p1, p2}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->handleSuccess(I[Ljava/lang/String;)V

    return-void
.end method

.method public isCanSend(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->isCanSend(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public registerUrl(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mNewDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->registerUrl(Ljava/lang/String;)V

    return-void
.end method

.method updateRatioDowngradeParams(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery;->mRatioDowngradeStrategy:Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;

    if-eqz v0, :cond_0

    invoke-static {v0, p1}, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->access$200(Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
