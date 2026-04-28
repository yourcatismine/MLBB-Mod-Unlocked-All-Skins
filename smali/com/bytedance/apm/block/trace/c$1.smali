.class Lcom/bytedance/apm/block/trace/c$1;
.super Ljava/lang/Object;
.source "FrameTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/c;->doBlock(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Z

.field final synthetic c:Lcom/bytedance/apm/block/trace/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/c;JZ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/c$1;->c:Lcom/bytedance/apm/block/trace/c;

    iput-wide p2, p0, Lcom/bytedance/apm/block/trace/c$1;->a:J

    iput-boolean p4, p0, Lcom/bytedance/apm/block/trace/c$1;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/c$1;->c:Lcom/bytedance/apm/block/trace/c;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/c;->a(Lcom/bytedance/apm/block/trace/c;)Lcom/bytedance/apm/block/trace/c$a;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/apm/block/trace/c$1;->a:J

    iget-boolean v3, p0, Lcom/bytedance/apm/block/trace/c$1;->b:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/block/trace/c$a;->collect(JZ)V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c$1;->c:Lcom/bytedance/apm/block/trace/c;

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/c;->b(Lcom/bytedance/apm/block/trace/c;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c$1;->c:Lcom/bytedance/apm/block/trace/c;

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/c;->b(Lcom/bytedance/apm/block/trace/c;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    iget-wide v2, p0, Lcom/bytedance/apm/block/trace/c$1;->a:J

    iget-boolean v4, p0, Lcom/bytedance/apm/block/trace/c$1;->b:Z

    invoke-virtual {v1, v2, v3, v4}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->doBlock(JZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
