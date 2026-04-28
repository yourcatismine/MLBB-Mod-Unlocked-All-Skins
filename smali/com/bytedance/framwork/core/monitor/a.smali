.class public Lcom/bytedance/framwork/core/monitor/a;
.super Ljava/lang/Object;
.source "FpsMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/monitor/a$b;,
        Lcom/bytedance/framwork/core/monitor/a$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static start(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static stop()V
    .locals 0

    return-void
.end method


# virtual methods
.method public getMonitorFPSStatus(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setIFPSCallBack(Lcom/bytedance/framwork/core/monitor/a$a;)V
    .locals 0

    return-void
.end method

.method public setIFrameCallBack(Lcom/bytedance/framwork/core/monitor/a$b;)V
    .locals 0

    return-void
.end method
