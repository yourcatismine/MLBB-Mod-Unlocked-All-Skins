.class public Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;
.super Ljava/lang/Object;
.source "CachingPolicy.java"


# static fields
.field public static final BMP_BPP_ARGB_4444:I = 0x10

.field public static final BMP_BPP_ARGB_8888:I = 0x20

.field public static final CACHE_PERIOD_AUTO:I = 0x0

.field public static final CACHE_PERIOD_NOT_RECYCLE:I = -0x1

.field public static final POLICY_DEFAULT:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

.field public static final POLICY_GREEDY:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

.field public static final POLICY_LAZY:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;


# instance fields
.field public bitsPerPixelOfCache:I

.field public forceRecyleThreshold:F

.field public maxCachePoolSizeFactorPercentage:F

.field public maxTimesOfReusableFinds:I

.field public maxTimesOfStrictReusableFinds:I

.field public periodOfRecycle:J

.field public reusableOffsetPixel:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v7, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

    const/16 v1, 0x10

    const v2, 0x3e99999a    # 0.3f

    const-wide/16 v3, 0x0

    const/16 v5, 0x32

    const v6, 0x3c23d70a    # 0.01f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;-><init>(IFJIF)V

    sput-object v7, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->POLICY_LAZY:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

    const/16 v9, 0x10

    const/high16 v10, 0x3f000000    # 0.5f

    const-wide/16 v11, -0x1

    const/16 v13, 0x32

    const v14, 0x3ba3d70a    # 0.005f

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;-><init>(IFJIF)V

    sput-object v0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->POLICY_GREEDY:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

    sput-object v7, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->POLICY_DEFAULT:Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;

    return-void
.end method

.method public constructor <init>(IFJIF)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3e99999a    # 0.3f

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->maxCachePoolSizeFactorPercentage:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->periodOfRecycle:J

    const v0, 0x3c23d70a    # 0.01f

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->forceRecyleThreshold:F

    const/4 v0, 0x0

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->reusableOffsetPixel:I

    const/16 v0, 0x14

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->maxTimesOfStrictReusableFinds:I

    const/16 v0, 0x96

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->maxTimesOfReusableFinds:I

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->bitsPerPixelOfCache:I

    const/16 p1, 0x20

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->bitsPerPixelOfCache:I

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->maxCachePoolSizeFactorPercentage:F

    iput-wide p3, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->periodOfRecycle:J

    iput p5, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->reusableOffsetPixel:I

    iput p6, p0, Lmaster/flame/danmaku/danmaku/model/android/CachingPolicy;->forceRecyleThreshold:F

    return-void
.end method
