.class public final synthetic Lcom/ttnet/gsdk/org/chromium/base/Callback$-CC;
.super Ljava/lang/Object;
.source "Callback.java"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    kind = 0x8
    versionHash = "e694eb0f451250a160502658293f575d5b1df0579ba735ad0f54ee9a7cac42a1"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public static $default$bind(Lcom/ttnet/gsdk/org/chromium/base/Callback;Ljava/lang/Object;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "_this"    # Lcom/ttnet/gsdk/org/chromium/base/Callback;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/Callback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/Callback$$ExternalSyntheticLambda0;-><init>(Lcom/ttnet/gsdk/org/chromium/base/Callback;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static synthetic $private$lambda$bind$0(Lcom/ttnet/gsdk/org/chromium/base/Callback;Ljava/lang/Object;)V
    .locals 0
    .param p0, "_this"    # Lcom/ttnet/gsdk/org/chromium/base/Callback;

    invoke-interface {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    return-void
.end method
