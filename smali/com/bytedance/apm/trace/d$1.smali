.class Lcom/bytedance/apm/trace/d$1;
.super Ljava/lang/Object;
.source "PageTimeMonitor.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/d;->a(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/ref/WeakReference;

.field final synthetic b:Ljava/lang/Integer;

.field final synthetic c:Lcom/bytedance/apm/trace/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/d;Ljava/lang/ref/WeakReference;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    iput-object p2, p0, Lcom/bytedance/apm/trace/d$1;->a:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/bytedance/apm/trace/d$1;->b:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/bytedance/apm/trace/d$1;->b:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v1}, Lcom/bytedance/apm/trace/d;->a(Lcom/bytedance/apm/trace/d;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v1}, Lcom/bytedance/apm/trace/d;->a(Lcom/bytedance/apm/trace/d;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/d;->b(Lcom/bytedance/apm/trace/d;)Ljava/lang/Runnable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/d;->c(Lcom/bytedance/apm/trace/d;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v2}, Lcom/bytedance/apm/trace/d;->b(Lcom/bytedance/apm/trace/d;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0, v1}, Lcom/bytedance/apm/trace/d;->a(Lcom/bytedance/apm/trace/d;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0, v1}, Lcom/bytedance/apm/trace/d;->a(Lcom/bytedance/apm/trace/d;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/d;->d(Lcom/bytedance/apm/trace/d;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v4, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v4}, Lcom/bytedance/apm/trace/d;->d(Lcom/bytedance/apm/trace/d;)J

    move-result-wide v4

    sub-long v4, v0, v4

    iget-object v6, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v6, v2, v3}, Lcom/bytedance/apm/trace/d;->a(Lcom/bytedance/apm/trace/d;J)J

    iget-object v6, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v6}, Lcom/bytedance/apm/trace/d;->e(Lcom/bytedance/apm/trace/d;)J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    cmp-long v6, v4, v2

    if-lez v6, :cond_3

    iget-object v2, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v2}, Lcom/bytedance/apm/trace/d;->f(Lcom/bytedance/apm/trace/d;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/agent/tracing/AutoPageTraceHelper;->reportViewIdStats(JLjava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/d$1;->c:Lcom/bytedance/apm/trace/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/d;->f(Lcom/bytedance/apm/trace/d;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "activityOnCreateToViewShow"

    invoke-static {v0, v1, v4, v5}, Lcom/bytedance/apm/agent/monitor/a;->reportTraceTime(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_3
    return-void
.end method
