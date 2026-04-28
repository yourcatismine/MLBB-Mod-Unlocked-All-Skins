.class Lcom/bytedance/apm/trace/fps/FpsTracer$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "FpsTracer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/FpsTracer;->startRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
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

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$1;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$1;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->start()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer$1;->a:Lcom/bytedance/apm/trace/fps/FpsTracer;

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->stop()V

    :goto_0
    return-void
.end method
