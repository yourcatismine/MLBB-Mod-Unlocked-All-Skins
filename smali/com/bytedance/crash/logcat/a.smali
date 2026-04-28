.class public Lcom/bytedance/crash/logcat/a;
.super Ljava/lang/Object;
.source "NpthLogcat.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 2

    const-string v0, "npth_logcat"

    const-string v1, "0.0.3-rc.0"

    invoke-static {v0, v1}, Lcom/bytedance/crash/NpthApi;->checkInnerSoFile(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/bytedance/crash/NpthApi;->registerSDKVersion(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
