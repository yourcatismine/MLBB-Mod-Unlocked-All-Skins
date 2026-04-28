.class Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;
.super Ljava/lang/Object;
.source "RealFpsTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/RealFpsTracer;->h()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->invalidate()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    move-result-object v0

    const-wide/16 v1, 0xa

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
