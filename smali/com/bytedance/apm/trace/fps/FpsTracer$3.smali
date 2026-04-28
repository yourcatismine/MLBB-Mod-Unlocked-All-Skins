.class Lcom/bytedance/apm/trace/fps/FpsTracer$3;
.super Ljava/lang/Object;
.source "FpsTracer.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/FpsTracer;->j()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/trace/fps/FpsTracer;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/fps/FpsTracer;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->c(Lcom/bytedance/apm/trace/fps/FpsTracer;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0, p1, p2}, Lcom/bytedance/apm/trace/fps/FpsTracer;->a(Lcom/bytedance/apm/trace/fps/FpsTracer;J)J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->d(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->d(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    move-result-object v0

    const-wide/32 v1, 0xf4240

    div-long v1, p1, v1

    invoke-interface {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/FpsTracer$d;->onFrame(J)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->e(Lcom/bytedance/apm/trace/fps/FpsTracer;)I

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->a(Lcom/bytedance/apm/trace/fps/FpsTracer;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->f(Lcom/bytedance/apm/trace/fps/FpsTracer;)J

    move-result-wide v1

    invoke-static {v0, v1, v2, p1, p2}, Lcom/bytedance/apm/trace/fps/FpsTracer;->a(Lcom/bytedance/apm/trace/fps/FpsTracer;JJ)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$3;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-static {v0, p1, p2}, Lcom/bytedance/apm/trace/fps/FpsTracer;->b(Lcom/bytedance/apm/trace/fps/FpsTracer;J)J

    return-void
.end method
