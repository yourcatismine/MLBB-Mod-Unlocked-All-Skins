.class Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;
.super Ljava/lang/Object;
.source "BarrageManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;->onDanmakuClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;

.field private final synthetic val$clickedDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;->this$2:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;

    iput-object p2, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;->val$clickedDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const-string p1, "onClick Report"

    const-string v0, "BarrageManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "type"

    const-string v2, "report"

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;->val$clickedDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object v1, v1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->userHash:Ljava/lang/String;

    const-string/jumbo v2, "userHash"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;->val$clickedDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object v1, v1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->text:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "text"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getJsonFromHashMap, JsonParse Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, ""

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/BarrageManager;->access$2()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnBarrageClicked"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
