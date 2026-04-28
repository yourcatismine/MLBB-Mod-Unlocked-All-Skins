.class public Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;
.super Ljava/lang/Object;
.source "BXStrategyManagePort.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native native_createBenchStrategy(I)V
.end method

.method private native native_releaseByteBenchStrategy(I)V
.end method


# virtual methods
.method public createByteBenchStrategy(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;->native_createBenchStrategy(I)V

    return-void
.end method

.method public releaseByteBenchStrategy(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;->native_releaseByteBenchStrategy(I)V

    return-void
.end method
