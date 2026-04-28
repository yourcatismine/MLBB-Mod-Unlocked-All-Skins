.class public final synthetic Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/Callback;


# instance fields
.field public final synthetic f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise$AsyncFunction;

.field public final synthetic f$1:Lcom/ttnet/gsdk/org/chromium/base/Promise;


# direct methods
.method public synthetic constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/Promise$AsyncFunction;Lcom/ttnet/gsdk/org/chromium/base/Promise;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda4;->f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise$AsyncFunction;

    iput-object p2, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda4;->f$1:Lcom/ttnet/gsdk/org/chromium/base/Promise;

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
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda4;->f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise$AsyncFunction;

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda4;->f$1:Lcom/ttnet/gsdk/org/chromium/base/Promise;

    invoke-static {v0, v1, p1}, Lcom/ttnet/gsdk/org/chromium/base/Promise;->lambda$then$2(Lcom/ttnet/gsdk/org/chromium/base/Promise$AsyncFunction;Lcom/ttnet/gsdk/org/chromium/base/Promise;Ljava/lang/Object;)V

    return-void
.end method
