.class public final Lcom/moba/unityplugin/BarrageManager;
.super Ljava/lang/Object;
.source "BarrageManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BarrageManager"

.field private static mBarrageWrapperDic:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private static mDebug:Z = false

.field private static mGameObjectName:Ljava/lang/String; = ""

.field private static mInstanceCount:J

.field private static mIsBarrageClicked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddBarrage(JLjava/lang/String;)V
    .locals 10

    const-string v0, "#"

    const-string v1, "0x"

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p2, "text"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->createDanmaku(I)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v2

    if-eqz v2, :cond_4

    const/4 v3, 0x5

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->padding:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/4 v3, 0x0

    :try_start_1
    const-string v4, "priority"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-byte v4, v4

    iput-byte v4, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->priority:B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_2
    iput-byte v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->priority:B

    :goto_0
    iput-boolean v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isLive:Z

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->getCurrentTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    const-wide/16 v3, 0x1770

    :try_start_3
    const-string v5, "durationMiliseconds"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-gtz v9, :cond_1

    goto :goto_1

    :cond_1
    move-wide v3, v5

    :catchall_1
    :cond_2
    :goto_1
    :try_start_4
    new-instance v5, Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-direct {v5, v3, v4}, Lmaster/flame/danmaku/danmaku/model/Duration;-><init>(J)V

    invoke-virtual {v2, v5}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setDuration(Lmaster/flame/danmaku/danmaku/model/Duration;)V

    iput-object p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->text:Ljava/lang/CharSequence;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    :try_start_5
    const-string/jumbo p2, "textSize"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->getDensity()F

    move-result v3

    mul-float p2, p2, v3

    iput p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textSize:F
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    :try_start_6
    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->getDensity()F

    move-result p2

    const/high16 v3, 0x41c80000    # 25.0f

    mul-float p2, p2, v3

    iput p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textSize:F
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    :goto_2
    const/4 p2, -0x1

    :try_start_7
    const-string/jumbo v3, "textColor"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textColor:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    :try_start_8
    iput p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textColor:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    :goto_3
    :try_start_9
    const-string/jumbo v3, "textShadowColor"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textShadowColor:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_4

    :catchall_4
    :try_start_a
    iput p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textShadowColor:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    :goto_4
    :try_start_b
    const-string/jumbo v3, "userHash"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->userHash:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    :try_start_c
    const-string v3, "hasBorder"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    if-eqz v3, :cond_3

    :try_start_d
    const-string v3, "borderColor"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->borderColor:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_5

    :catchall_6
    :try_start_e
    iput p2, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->borderColor:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    :catchall_7
    :cond_3
    :goto_5
    :try_start_f
    invoke-virtual {p0, v2}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    goto :goto_6

    :catchall_8
    move-exception p0

    sget-boolean p1, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "AddBarrage, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BarrageManager"

    invoke-static {p1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_6
    return-void
.end method

.method public static CreateBarrageView(Ljava/lang/String;)J
    .locals 10

    const-string v0, "barrageClicked"

    const-wide/16 v1, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p0, "uniWebViewName"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v4

    invoke-virtual {v4, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->getUniWebViewDialog(Ljava/lang/String;)Lcom/onevcat/uniwebview/UniWebViewDialog;

    move-result-object p0

    if-nez p0, :cond_0

    return-wide v1

    :cond_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v6, 0x5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->create()Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v6

    new-array v7, v5, [F

    const/high16 v8, 0x40400000    # 3.0f

    const/4 v9, 0x0

    aput v8, v7, v9

    const/4 v8, 0x2

    invoke-virtual {v6, v8, v7}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setDanmakuStyle(I[F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v7

    invoke-virtual {v7, v9}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setDuplicateMergingEnabled(Z)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setScrollSpeedFactor(F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v7

    invoke-virtual {v7, v8}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setScaleTextSize(F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v7

    invoke-virtual {v7, v4}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->preventOverlapping(Ljava/util/Map;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v4

    const/16 v7, 0xa

    invoke-virtual {v4, v7}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setDanmakuMargin(I)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v4, "true"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/moba/unityplugin/BarrageManager;->mIsBarrageClicked:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_2
    sput-boolean v9, Lcom/moba/unityplugin/BarrageManager;->mIsBarrageClicked:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :cond_1
    :goto_0
    :try_start_3
    const-string v0, "maxLines"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6, v3}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setMaximumLines(Ljava/util/Map;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :try_start_4
    new-instance v0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    invoke-direct {v0, p0, v6}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;-><init>(Landroid/app/Dialog;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    sget-wide v3, Lcom/moba/unityplugin/BarrageManager;->mInstanceCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/moba/unityplugin/BarrageManager;->mInstanceCount:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/moba/unityplugin/BarrageManager;->addBarrageWrapper(Ljava/lang/String;Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    move-wide v1, v3

    goto :goto_1

    :catchall_3
    move-exception p0

    :goto_1
    sget-boolean v0, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "CreateBarrageView, Throwable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BarrageManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-wide v3, v1

    :goto_2
    return-wide v3
.end method

.method public static DestroyBarrageView(J)V
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->removeBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->fini()V

    :cond_0
    return-void
.end method

.method public static HideBarrageView(J)V
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->hide()V

    :cond_0
    return-void
.end method

.method public static Init(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    sput-object p0, Lcom/moba/unityplugin/BarrageManager;->mGameObjectName:Ljava/lang/String;

    :cond_0
    sget-boolean p0, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Init, gameObjectName: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", parametersJson: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BarrageManager"

    invoke-static {p1, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static IsAvailable()Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "master.flame.danmaku.danmaku.model.android.DanmakuContext"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static PauseBarrageView(J)V
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->pause()V

    :cond_0
    return-void
.end method

.method public static ResumeBarrageView(J)V
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->resume()V

    :cond_0
    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    return-void
.end method

.method public static ShowBarrageView(J)V
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->show()V

    :cond_0
    return-void
.end method

.method static synthetic access$0(Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/BarrageManager;->runSafelyOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/BarrageManager;->mIsBarrageClicked:Z

    return v0
.end method

.method static synthetic access$2()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method private static addBarrageWrapper(Ljava/lang/String;Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V
    .locals 1

    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mBarrageWrapperDic:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/BarrageManager;->mBarrageWrapperDic:Ljava/util/HashMap;

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mBarrageWrapperDic:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addBarrageWrapper, Throwable: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BarrageManager"

    invoke-static {p1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static getBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mBarrageWrapperDic:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getBarrageWrapper, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BarrageManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object v1
.end method

.method private static removeBarrageWrapper(Ljava/lang/String;)Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/BarrageManager;->mBarrageWrapperDic:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/moba/unityplugin/BarrageManager;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "removeBarrageWrapper, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BarrageManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object v1
.end method

.method private static runSafelyOnUiThread(Ljava/lang/Runnable;)V
    .locals 2

    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    new-instance v1, Lcom/moba/unityplugin/BarrageManager$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/BarrageManager$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
