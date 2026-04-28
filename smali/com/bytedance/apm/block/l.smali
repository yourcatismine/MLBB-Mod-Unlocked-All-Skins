.class public Lcom/bytedance/apm/block/l;
.super Ljava/lang/Object;
.source "NpthBlock.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/block/l$1;

    invoke-direct {v0}, Lcom/bytedance/apm/block/l$1;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/block/j;->a(Ljava/lang/Runnable;)V

    new-instance v0, Lcom/bytedance/apm/block/l$2;

    invoke-direct {v0}, Lcom/bytedance/apm/block/l$2;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/block/j;->b(Ljava/lang/Runnable;)V

    new-instance v0, Lcom/bytedance/apm/block/l$3;

    invoke-direct {v0}, Lcom/bytedance/apm/block/l$3;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/block/j;->c(Ljava/lang/Runnable;)V

    return-void
.end method
