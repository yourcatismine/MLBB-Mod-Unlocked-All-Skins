.class Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DanmakuTouchHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;


# direct methods
.method constructor <init>(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object p1

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDanmakuView;->getOnDanmakuClickListener()Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getXOff()F

    move-result v0

    invoke-static {p1, v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$1(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getYOff()F

    move-result v0

    invoke-static {p1, v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$2(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getOnDanmakuClickListener()Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v1

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->getXOff()F

    move-result v1

    invoke-static {v0, v1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$1(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v1

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->getYOff()F

    move-result v1

    invoke-static {v0, v1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$2(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$3(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;FF)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$4(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;Lmaster/flame/danmaku/danmaku/model/IDanmakus;Z)Z

    :cond_1
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$3(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;FF)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {v1, p1, v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$4(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;Lmaster/flame/danmaku/danmaku/model/IDanmakus;Z)Z

    move-result v0

    :cond_0
    if-nez v0, :cond_1

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;->this$0:Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-static {p1}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->access$5(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Z

    move-result v0

    :cond_1
    return v0
.end method
