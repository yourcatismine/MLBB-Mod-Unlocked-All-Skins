.class public Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;
.super Ljava/lang/Object;
.source "UserProfileHelper.java"

# interfaces
.implements Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/UserProfileHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UserProfileRetryCallback"
.end annotation


# static fields
.field private static final MAX_RETRY_TIMES:I = 0x1

.field private static final RETRY_TIME_INTERVAL:J = 0xea60L


# instance fields
.field private mOriginalCallback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

.field private final mRetry:Z

.field private mRetryTimes:I

.field private mRunnable:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetryTimes:I

    iput-object p2, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mOriginalCallback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    iput-boolean p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetry:Z

    return-void
.end method

.method synthetic constructor <init>(ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Lcom/ss/android/common/applog/UserProfileHelper$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;-><init>(ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V

    return-void
.end method

.method private onRetry()V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    const-wide/32 v1, 0xea60

    invoke-static {v0, v1, v2}, Lcom/ss/android/common/applog/UserProfileHelper;->postRunnableDelay(Ljava/lang/Runnable;J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onFail(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetry:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetryTimes:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    invoke-direct {p0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->onRetry()V

    iget p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetryTimes:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRetryTimes:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mOriginalCallback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onFail(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mOriginalCallback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onSuccess()V

    :cond_0
    return-void
.end method

.method public setRunnable(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method
