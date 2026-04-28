.class Lcom/bytedance/apm/block/trace/e$1;
.super Ljava/lang/Object;
.source "JankTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/e;->doFrame([JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:[J

.field final synthetic c:Lcom/bytedance/apm/block/trace/e;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/e;J[J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/e$1;->c:Lcom/bytedance/apm/block/trace/e;

    iput-wide p2, p0, Lcom/bytedance/apm/block/trace/e$1;->a:J

    iput-object p4, p0, Lcom/bytedance/apm/block/trace/e$1;->b:[J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/e$1;->c:Lcom/bytedance/apm/block/trace/e;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/e;->a(Lcom/bytedance/apm/block/trace/e;)Lcom/bytedance/apm/block/trace/e$b;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/apm/block/trace/e$1;->a:J

    iget-object v3, p0, Lcom/bytedance/apm/block/trace/e$1;->b:[J

    invoke-interface {v0, v1, v2, v3}, Lcom/bytedance/apm/block/trace/e$b;->doFrame(J[J)V

    return-void
.end method
