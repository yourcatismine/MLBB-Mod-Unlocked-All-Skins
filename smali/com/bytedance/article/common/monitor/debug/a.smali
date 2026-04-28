.class public Lcom/bytedance/article/common/monitor/debug/a;
.super Ljava/lang/Object;
.source "DebugLogUploadManager.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static formatLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFileUploadModuleForType(Ljava/lang/String;)Lcom/bytedance/article/common/monitor/debug/b;
    .locals 0

    new-instance p0, Lcom/bytedance/article/common/monitor/debug/a$1;

    invoke-direct {p0}, Lcom/bytedance/article/common/monitor/debug/a$1;-><init>()V

    return-object p0
.end method

.method public static registerModule(Ljava/lang/String;Lcom/bytedance/article/common/monitor/debug/b;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static unRegisterUploadContentModule(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
