.class public Lcom/benchmark/strategy/ByteBenchAppLogSamplingHelper;
.super Ljava/lang/Object;
.source "ByteBenchAppLogSamplingHelper.java"


# static fields
.field public static final RATE_1:F = 0.01f

.field public static appSamplingHitInterface:Lcom/benchmark/strategy/AppSamplingHitInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAppLogInSample(Ljava/lang/String;)Z
    .locals 3

    sget-object v0, Lcom/benchmark/strategy/ByteBenchAppLogSamplingHelper;->appSamplingHitInterface:Lcom/benchmark/strategy/AppSamplingHitInterface;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const v2, 0x3c23d70a    # 0.01f

    invoke-interface {v0, p0, v2}, Lcom/benchmark/strategy/AppSamplingHitInterface;->isHitSample(Ljava/lang/String;F)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
