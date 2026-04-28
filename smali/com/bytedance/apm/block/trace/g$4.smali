.class Lcom/bytedance/apm/block/trace/g$4;
.super Lcom/bytedance/apm/block/trace/j;
.source "MainThreadMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/g;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/trace/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/g;Landroid/view/Window$Callback;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g$4;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-direct {p0, p2}, Lcom/bytedance/apm/block/trace/j;-><init>(Landroid/view/Window$Callback;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->h(Lcom/bytedance/apm/block/trace/g;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->a:Lcom/bytedance/apm/block/trace/g;

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/block/trace/f;->addInputEventInfo(J)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->b:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->h(Lcom/bytedance/apm/block/trace/g;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->a:Lcom/bytedance/apm/block/trace/g;

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/block/trace/f;->addInputEventInfo(J)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$4;->b:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
