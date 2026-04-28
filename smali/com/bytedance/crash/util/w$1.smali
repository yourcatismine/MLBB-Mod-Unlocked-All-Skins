.class final Lcom/bytedance/crash/util/w$1;
.super Ljava/lang/Object;
.source "MapsMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/util/w;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/util/w;->sendMapsInfo()V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    const/16 v1, 0x258

    invoke-static {v1}, Lcom/bytedance/crash/runtime/b;->getMapsCollectInterval(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
