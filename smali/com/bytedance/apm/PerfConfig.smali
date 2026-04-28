.class public Lcom/bytedance/apm/PerfConfig;
.super Ljava/lang/Object;
.source "PerfConfig.java"


# static fields
.field static a:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isReportMessage()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/PerfConfig;->a:Z

    return v0
.end method

.method public static setReportMessage()V
    .locals 2

    const-string v0, "PerfConfig"

    const-string v1, "setReportMessage set true"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/PerfConfig;->a:Z

    return-void
.end method
