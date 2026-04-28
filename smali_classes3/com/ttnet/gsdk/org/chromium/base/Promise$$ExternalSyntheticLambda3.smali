.class public final synthetic Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/Callback;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic bind(Ljava/lang/Object;)Ljava/lang/Runnable;
    .locals 0

    invoke-static {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/Callback$-CC;->$default$bind(Lcom/ttnet/gsdk/org/chromium/base/Callback;Ljava/lang/Object;)Ljava/lang/Runnable;

    move-result-object p1

    return-object p1
.end method

.method public final onResult(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Exception;

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/base/Promise;->lambda$then$0(Ljava/lang/Exception;)V

    return-void
.end method
