.class Lmaster/flame/danmaku/controller/DrawHandler$3;
.super Ljava/lang/Object;
.source "DrawHandler.java"

# interfaces
.implements Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmaster/flame/danmaku/controller/DrawHandler;->prepare(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmaster/flame/danmaku/controller/DrawHandler;

.field private final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lmaster/flame/danmaku/controller/DrawHandler;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    iput-object p2, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDanmakuAdd(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 4

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isTimeOut()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v0

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-virtual {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->getCurrentTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$17(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object p1

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v2, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    cmp-long p1, v0, v2

    if-gez p1, :cond_2

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$18(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$13(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-result-object p1

    iget-boolean p1, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$15(Lmaster/flame/danmaku/controller/DrawHandler;)V

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {p1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$17(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object p1

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v2, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    cmp-long p1, v0, v2

    if-gtz p1, :cond_3

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    const/16 v2, 0xb

    invoke-virtual {p1, v2, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public onDanmakuConfigChanged()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$19(Lmaster/flame/danmaku/controller/DrawHandler;)V

    return-void
.end method

.method public onDanmakuShown(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$2(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$2(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    move-result-object v0

    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/DrawHandler$Callback;->danmakuShown(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    :cond_0
    return-void
.end method

.method public onDanmakusDrawingFinished()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$2(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$2(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/DrawHandler$Callback;->drawingFinished()V

    :cond_0
    return-void
.end method

.method public ready()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$16(Lmaster/flame/danmaku/controller/DrawHandler;)V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$3;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
