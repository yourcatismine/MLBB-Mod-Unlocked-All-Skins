.class public final synthetic Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/Callback;


# instance fields
.field public final synthetic f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise;

.field public final synthetic f$1:Lcom/ttnet/gsdk/org/chromium/base/Function;


# direct methods
.method public synthetic constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/Promise;Lcom/ttnet/gsdk/org/chromium/base/Function;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda0;->f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise;

    iput-object p2, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda0;->f$1:Lcom/ttnet/gsdk/org/chromium/base/Function;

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

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda0;->f$0:Lcom/ttnet/gsdk/org/chromium/base/Promise;

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/Promise$$ExternalSyntheticLambda0;->f$1:Lcom/ttnet/gsdk/org/chromium/base/Function;

    invoke-static {v0, v1, p1}, Lcom/ttnet/gsdk/org/chromium/base/Promise;->lambda$then$1(Lcom/ttnet/gsdk/org/chromium/base/Promise;Lcom/ttnet/gsdk/org/chromium/base/Function;Ljava/lang/Object;)V

    return-void
.end method
