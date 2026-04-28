.class Lcom/bytedance/apm6/b;
.super Ljava/lang/Object;
.source "DefaultMapsCollectService.java"

# interfaces
.implements Lcom/bytedance/apm6/memory/b;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public start()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/npth/a;->startMonitor()V

    return-void
.end method

.method public stop()V
    .locals 0

    return-void
.end method
