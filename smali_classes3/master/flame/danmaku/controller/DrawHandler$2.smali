.class Lmaster/flame/danmaku/controller/DrawHandler$2;
.super Lmaster/flame/danmaku/controller/UpdateThread;
.source "DrawHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmaster/flame/danmaku/controller/DrawHandler;->updateInNewThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmaster/flame/danmaku/controller/DrawHandler;


# direct methods
.method constructor <init>(Lmaster/flame/danmaku/controller/DrawHandler;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-direct {p0, p2}, Lmaster/flame/danmaku/controller/UpdateThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    :goto_0
    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler$2;->isQuited()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v2}, Lmaster/flame/danmaku/controller/DrawHandler;->access$3(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    iget-object v6, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v6}, Lmaster/flame/danmaku/controller/DrawHandler;->access$4(Lmaster/flame/danmaku/controller/DrawHandler;)J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/16 v4, 0x1

    cmp-long v8, v6, v4

    if-lez v8, :cond_1

    iget-object v6, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v6}, Lmaster/flame/danmaku/controller/DrawHandler;->access$5(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v4, v5}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0, v2, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->access$6(Lmaster/flame/danmaku/controller/DrawHandler;J)J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-gez v6, :cond_2

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v4}, Lmaster/flame/danmaku/controller/DrawHandler;->access$5(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result v4

    if-nez v4, :cond_2

    const-wide/16 v4, 0x3c

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->sleep(J)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$7(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/IDanmakuViewController;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->drawDanmakus()J

    move-result-wide v0

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v4}, Lmaster/flame/danmaku/controller/DrawHandler;->access$8(Lmaster/flame/danmaku/controller/DrawHandler;)J

    move-result-wide v4

    cmp-long v6, v0, v4

    if-lez v6, :cond_3

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v4}, Lmaster/flame/danmaku/controller/DrawHandler;->access$9(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$10(Lmaster/flame/danmaku/controller/DrawHandler;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    :cond_3
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$11(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    const-wide/32 v4, 0x989680

    invoke-static {v0, v4, v5}, Lmaster/flame/danmaku/controller/DrawHandler;->access$12(Lmaster/flame/danmaku/controller/DrawHandler;J)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$13(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-result-object v0

    iget-boolean v0, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$14(Lmaster/flame/danmaku/controller/DrawHandler;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHandler;->access$13(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-result-object v0

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v4}, Lmaster/flame/danmaku/controller/DrawHandler;->access$9(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    move-result-object v4

    iget-wide v4, v4, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x1f4

    cmp-long v6, v0, v4

    if-lez v6, :cond_5

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-static {v4}, Lmaster/flame/danmaku/controller/DrawHandler;->access$15(Lmaster/flame/danmaku/controller/DrawHandler;)V

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler$2;->this$0:Lmaster/flame/danmaku/controller/DrawHandler;

    const-wide/16 v5, 0xa

    sub-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->access$12(Lmaster/flame/danmaku/controller/DrawHandler;J)V

    :cond_5
    :goto_1
    move-wide v0, v2

    goto/16 :goto_0

    :cond_6
    :goto_2
    return-void
.end method
