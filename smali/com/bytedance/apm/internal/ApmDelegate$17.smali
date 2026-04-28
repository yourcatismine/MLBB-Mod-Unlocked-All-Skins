.class Lcom/bytedance/apm/internal/ApmDelegate$17;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->d(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v1}, Lcom/bytedance/apm/internal/ApmDelegate;->c(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/config/e;->isEnableMultiProcessRequestSetting()Z

    move-result v1

    new-instance v2, Lcom/bytedance/apm/internal/ApmDelegate$17$1;

    invoke-direct {v2, p0}, Lcom/bytedance/apm/internal/ApmDelegate$17$1;-><init>(Lcom/bytedance/apm/internal/ApmDelegate$17;)V

    iget-object v3, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v3}, Lcom/bytedance/apm/internal/ApmDelegate;->c(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/e;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm/config/e;->getSlardarConfigUrls()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->initParams(ZLcom/bytedance/apm/core/d;Ljava/util/List;)V

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->c(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/config/e;->isForceUpdateSlardarSetting()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->d(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->forceUpdateFromRemote(Lcom/bytedance/apm/core/d;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$17;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->d(Lcom/bytedance/apm/internal/ApmDelegate;)Lcom/bytedance/apm/config/SlardarConfigManagerImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/config/SlardarConfigManagerImpl;->fetchConfig()V

    :goto_0
    return-void
.end method
