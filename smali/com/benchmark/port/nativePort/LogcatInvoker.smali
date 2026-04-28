.class public Lcom/benchmark/port/nativePort/LogcatInvoker;
.super Ljava/lang/Object;
.source "LogcatInvoker.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->loadLibs()V

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->loadLibs()V

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Log(BLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private static native nativeSetLogLevel(B)V
.end method

.method public static setLogLevel(B)V
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/benchmark/port/nativePort/LogcatInvoker;->nativeSetLogLevel(B)V

    :cond_0
    return-void
.end method
