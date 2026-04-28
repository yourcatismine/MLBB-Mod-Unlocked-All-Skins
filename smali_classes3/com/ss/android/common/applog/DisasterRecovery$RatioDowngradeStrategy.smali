.class public Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;
.super Ljava/lang/Object;
.source "DisasterRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/DisasterRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RatioDowngradeStrategy"
.end annotation


# static fields
.field private static final BACK_OFF_DENOMINATOR:I = 0x2710

.field private static final KEY_BACK_OFF_RATIO:Ljava/lang/String; = "backoff_ratio"

.field private static final KEY_MAX_REQUEST_FREQUENCY:Ljava/lang/String; = "max_request_frequency"

.field private static final MAX_REQUEST_FREQUENCY_DEFAULT:I = 0x6

.field private static final MIN_REQUEST_FREQUENCY_DEFAULT:I = 0x1


# instance fields
.field private mBackoffRatio:I

.field private mBackoffWindowSendCount:I

.field private mBackoffWindowStartTime:J

.field private mMaxRequestFrequency:I

.field final synthetic this$0:Lcom/ss/android/common/applog/DisasterRecovery;


# direct methods
.method public constructor <init>(Lcom/ss/android/common/applog/DisasterRecovery;)V
    .locals 2

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->this$0:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    const/4 v0, 0x6

    iput v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mMaxRequestFrequency:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    iput p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    return-void
.end method

.method static synthetic access$200(Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->updateRatioDowngradeParams(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$300(Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;J)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->checkRatioDowngrade(J)I

    move-result p0

    return p0
.end method

.method private checkRatioDowngrade(J)I
    .locals 9

    iget v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    const/4 v1, -0x1

    if-lez v0, :cond_3

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLog;->checkValidInterval(J)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/32 p1, 0xea60

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    add-long v6, v4, p1

    const/4 v0, 0x1

    cmp-long v8, v2, v6

    if-gez v8, :cond_2

    iget p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    iget p2, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mMaxRequestFrequency:I

    if-lt p1, p2, :cond_1

    return v1

    :cond_1
    add-int/2addr p1, v0

    iput p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    goto :goto_0

    :cond_2
    sub-long/2addr v2, v4

    div-long/2addr v2, p1

    mul-long v2, v2, p1

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    iput v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    :cond_3
    :goto_0
    iget p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    const/16 p2, 0x2710

    if-lt p1, p2, :cond_4

    return v1

    :cond_4
    if-lez p1, :cond_5

    if-ge p1, p2, :cond_5

    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    iget p2, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    if-ge p1, p2, :cond_5

    return v1

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method private updateRatioDowngradeParams(Lorg/json/JSONObject;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "backoff_ratio"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    if-ltz v0, :cond_1

    const/16 v2, 0x2710

    if-le v0, v2, :cond_2

    :cond_1
    iput v1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    :cond_2
    iget v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    const/4 v2, 0x6

    const/4 v3, 0x1

    if-lez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x6

    :goto_0
    const-string v4, "max_request_frequency"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mMaxRequestFrequency:I

    if-lt p1, v3, :cond_4

    if-le p1, v2, :cond_5

    :cond_4
    iput v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mMaxRequestFrequency:I

    :cond_5
    iget p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    const-wide/16 v4, 0x0

    if-lez p1, :cond_6

    iget-wide v6, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    cmp-long v0, v6, v4

    if-nez v0, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    iput v3, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    goto :goto_1

    :cond_6
    if-nez p1, :cond_7

    iput-wide v4, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    iput v1, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    :cond_7
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "updateRatioDowngradeParams mBackoffRatio: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffRatio:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mMaxRequestFrequency: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mMaxRequestFrequency:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mBackoffWindowStartTime: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowStartTime:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", mBackoffWindowSendCount: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$RatioDowngradeStrategy;->mBackoffWindowSendCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void
.end method
