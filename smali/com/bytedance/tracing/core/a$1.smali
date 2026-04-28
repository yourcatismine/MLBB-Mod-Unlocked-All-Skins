.class Lcom/bytedance/tracing/core/a$1;
.super Ljava/lang/Object;
.source "Span.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/tracing/core/a;->finish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/tracing/core/a;


# direct methods
.method constructor <init>(Lcom/bytedance/tracing/core/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/tracing/core/a$1;->a:Lcom/bytedance/tracing/core/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/tracing/internal/c;

    iget-object v2, p0, Lcom/bytedance/tracing/core/a$1;->a:Lcom/bytedance/tracing/core/a;

    invoke-direct {v1, v2}, Lcom/bytedance/tracing/internal/c;-><init>(Lcom/bytedance/tracing/core/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
