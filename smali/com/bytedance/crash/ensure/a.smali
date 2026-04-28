.class public Lcom/bytedance/crash/ensure/a;
.super Ljava/lang/Object;
.source "EnsureInitInner.java"


# static fields
.field private static a:Z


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

.method public static init()V
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/ensure/a;->a:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/ensure/a;->a:Z

    :try_start_0
    new-instance v0, Lcom/bytedance/crash/ensure/EnsureInitInner$1;

    invoke-direct {v0}, Lcom/bytedance/crash/ensure/EnsureInitInner$1;-><init>()V

    const-class v1, Lcom/bytedance/services/apm/api/IEnsure;

    invoke-static {v1, v0}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/bytedance/services/apm/api/b;->setEnsureImpl(Lcom/bytedance/services/apm/api/IEnsure;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
