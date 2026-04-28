.class Lcom/bytedance/apm/block/trace/e$2;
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
.field final synthetic a:Lcom/bytedance/apm/block/trace/e;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/e$2;->a:Lcom/bytedance/apm/block/trace/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/e$2;->a:Lcom/bytedance/apm/block/trace/e;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/e;->a(Lcom/bytedance/apm/block/trace/e;)Lcom/bytedance/apm/block/trace/e$b;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm/block/trace/e$b;->collectEnd()V

    return-void
.end method
