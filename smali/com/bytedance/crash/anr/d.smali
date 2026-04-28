.class public Lcom/bytedance/crash/anr/d;
.super Ljava/lang/Object;
.source "ANRStatus.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static noRun()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/k;->getInstance()Lcom/bytedance/crash/runtime/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/k;->noMessageDispatch()Z

    move-result v0

    return v0
.end method
