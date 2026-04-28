.class public Lcom/bytedance/crash/NpthOther;
.super Ljava/lang/Object;
.source "NpthOther.java"


# static fields
.field public static final ENABLE_ALOG:Z = true


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 2

    :try_start_0
    const-class v0, Lcom/bytedance/services/apm/api/IFdCheck;

    new-instance v1, Lcom/bytedance/crash/NpthOther$1;

    invoke-direct {v1}, Lcom/bytedance/crash/NpthOther$1;-><init>()V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    const-class v0, Lcom/bytedance/services/apm/api/h;

    new-instance v1, Lcom/bytedance/crash/NpthOther$2;

    invoke-direct {v1}, Lcom/bytedance/crash/NpthOther$2;-><init>()V

    invoke-static {v0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
