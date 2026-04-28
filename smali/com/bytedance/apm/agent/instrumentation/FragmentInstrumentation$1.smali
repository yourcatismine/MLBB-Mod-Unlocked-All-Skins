.class final Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;
.super Ljava/lang/Object;
.source "FragmentInstrumentation.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->registerOnGlobalLayoutListener(Ljava/lang/String;Landroid/view/View;Ljava/lang/Integer;JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Integer;

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Integer;JLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->a:Ljava/lang/Integer;

    iput-wide p2, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->b:J

    iput-object p4, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$100()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$102(J)J

    :cond_1
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$200()Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$200()Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_2
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$202(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-static {v2}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$300()Ljava/lang/Runnable;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$300()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3
    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->b:J

    sub-long v2, v0, v2

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$100()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x1

    cmp-long v6, v0, v4

    if-lez v6, :cond_4

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$400()J

    move-result-wide v0

    cmp-long v4, v2, v0

    if-gez v4, :cond_4

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->access$500()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/apm/agent/monitor/a;->reportTraceTime(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :cond_4
    :goto_0
    return-void
.end method
