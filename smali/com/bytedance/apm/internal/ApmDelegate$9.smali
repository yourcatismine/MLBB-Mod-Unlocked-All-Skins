.class Lcom/bytedance/apm/internal/ApmDelegate$9;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Lcom/bytedance/news/common/service/manager/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->h()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/news/common/service/manager/b<",
        "Lcom/bytedance/services/apm/api/ILaunchTrace;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$9;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/bytedance/services/apm/api/ILaunchTrace;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/impl/LaunchTraceImpl;

    invoke-direct {v0}, Lcom/bytedance/apm/impl/LaunchTraceImpl;-><init>()V

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/internal/ApmDelegate$9;->create()Lcom/bytedance/services/apm/api/ILaunchTrace;

    move-result-object v0

    return-object v0
.end method
