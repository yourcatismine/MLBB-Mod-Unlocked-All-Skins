.class Lcom/bytedance/apm/block/trace/c$3;
.super Ljava/lang/Object;
.source "FrameTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/c;->removeFpsTracer(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

.field final synthetic b:Lcom/bytedance/apm/block/trace/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/c;Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/c$3;->b:Lcom/bytedance/apm/block/trace/c;

    iput-object p2, p0, Lcom/bytedance/apm/block/trace/c$3;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/c$3;->b:Lcom/bytedance/apm/block/trace/c;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/c;->b(Lcom/bytedance/apm/block/trace/c;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c$3;->a:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
