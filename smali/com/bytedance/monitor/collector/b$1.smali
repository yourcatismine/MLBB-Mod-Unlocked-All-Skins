.class Lcom/bytedance/monitor/collector/b$1;
.super Ljava/lang/Object;
.source "AbsMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/b;->refreshConfig(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/bytedance/monitor/collector/b;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/b;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iput p2, p0, Lcom/bytedance/monitor/collector/b$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iget v0, v0, Lcom/bytedance/monitor/collector/b;->b:I

    const/4 v1, -0x1

    if-gt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iget v0, v0, Lcom/bytedance/monitor/collector/b;->b:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iget v0, v0, Lcom/bytedance/monitor/collector/b;->c:I

    iget v1, p0, Lcom/bytedance/monitor/collector/b$1;->a:I

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iput v1, v0, Lcom/bytedance/monitor/collector/b;->c:I

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b$1;->b:Lcom/bytedance/monitor/collector/b;

    iget v1, p0, Lcom/bytedance/monitor/collector/b$1;->a:I

    invoke-virtual {v0, v1}, Lcom/bytedance/monitor/collector/b;->a(I)V

    :cond_1
    return-void
.end method
