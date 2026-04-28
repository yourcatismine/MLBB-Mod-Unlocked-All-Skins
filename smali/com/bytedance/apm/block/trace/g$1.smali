.class Lcom/bytedance/apm/block/trace/g$1;
.super Lcom/bytedance/monitor/collector/a;
.source "MainThreadMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/g;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/trace/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/g;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g$1;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/a;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchEnd(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchEnd(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/apm/block/trace/g$1;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {p1}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;)V

    return-void
.end method

.method public dispatchStart(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchStart(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$1;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0, p1}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/String;)V

    return-void
.end method

.method public isValid()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$1;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;)Z

    move-result v0

    return v0
.end method
