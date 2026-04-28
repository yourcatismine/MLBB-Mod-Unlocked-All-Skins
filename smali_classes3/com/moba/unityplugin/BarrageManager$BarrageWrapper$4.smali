.class Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;
.super Ljava/lang/Object;
.source "BarrageManager.java"

# interfaces
.implements Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;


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

    iput-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDanmakuClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;)Z
    .locals 6

    const-string v0, "onDanmakuClick"

    const-string v1, "BarrageManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->first()Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v3, "type"

    const-string v4, "click"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "userHash"

    iget-object v4, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->userHash:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "text"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getJsonFromHashMap, JsonParse Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, ""

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/BarrageManager;->access$2()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OnBarrageClicked"

    invoke-static {v2, v3, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-static {v1}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->access$1(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Lmaster/flame/danmaku/controller/IDanmakuView;

    move-result-object v1

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->getView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-static {v2}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->access$2(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Landroid/app/Dialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcom/muf/sdk/danmaku/R$layout;->popuplayout:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/PopupWindow;

    const/4 v4, 0x1

    const/4 v5, -0x2

    invoke-direct {v3, v2, v5, v5, v4}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    sget v4, Lcom/muf/sdk/danmaku/R$id;->imageButtonCopy:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    sget v5, Lcom/muf/sdk/danmaku/R$id;->imageButtonReport:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    new-instance v5, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$1;

    invoke-direct {v5, p0, p1}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$1;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;

    invoke-direct {v4, p0, p1}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4$2;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getLeft()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getBottom()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v3, v1, v0, v2, p1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    :cond_0
    return v0
.end method

.method public onDanmakuLongClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;)Z
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "BarrageManager"

    const-string v0, "onDanmakuLongClick"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onViewClick(Lmaster/flame/danmaku/controller/IDanmakuView;)Z
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "BarrageManager"

    const-string v0, "onViewClick"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;->this$1:Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-virtual {p1}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->resume()V

    const/4 p1, 0x0

    return p1
.end method
