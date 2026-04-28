.class public Lcom/bytedancehttpdns/httpdns/Ipv6DetectCall;
.super Ljava/lang/Object;
.source "Ipv6DetectCall.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/Ipv6DetectCall;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 1

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->detectNetworkReachable()V

    const/4 v0, 0x0

    return-object v0
.end method
