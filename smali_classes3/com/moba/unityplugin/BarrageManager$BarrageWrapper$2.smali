.class Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$2;
.super Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;
.source "BarrageManager.java"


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

    iput-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$2;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-direct {p0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic parse()Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$2;->parse()Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    move-result-object v0

    return-object v0
.end method

.method protected parse()Lmaster/flame/danmaku/danmaku/model/android/Danmakus;
    .locals 1

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>()V

    return-object v0
.end method
