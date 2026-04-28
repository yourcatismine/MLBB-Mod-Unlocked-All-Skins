.class Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;
.super Ljava/lang/Object;
.source "BarrageManager.java"

# interfaces
.implements Lmaster/flame/danmaku/controller/DrawHandler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public danmakuShown(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 0

    return-void
.end method

.method public drawingFinished()V
    .locals 0

    return-void
.end method

.method public prepared()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-static {v0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->access$1(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->start()V

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-static {v0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->access$1(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->show()V

    return-void
.end method

.method public updateTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V
    .locals 0

    return-void
.end method
