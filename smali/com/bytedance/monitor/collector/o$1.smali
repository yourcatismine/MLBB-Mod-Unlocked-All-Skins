.class Lcom/bytedance/monitor/collector/o$1;
.super Ljava/lang/Object;
.source "PerfMonitorManager.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/o;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/o;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/o;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o$1;->a:Lcom/bytedance/monitor/collector/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityPause(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/monitor/collector/o$1;->a:Lcom/bytedance/monitor/collector/o;

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/o;->stopStackSampling()V

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/monitor/collector/o$1;->a:Lcom/bytedance/monitor/collector/o;

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/o;->startStackSampling()V

    return-void
.end method
