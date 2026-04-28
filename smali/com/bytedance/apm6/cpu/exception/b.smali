.class public Lcom/bytedance/apm6/cpu/exception/b;
.super Ljava/lang/Object;
.source "CpuExceptionJudgeHelper.java"


# static fields
.field private static a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/cpu/a;->getInstance()Lcom/bytedance/apm6/cpu/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/a;->getCpuSceneString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm6/cpu/exception/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    sput-object v0, Lcom/bytedance/apm6/cpu/exception/b;->a:Ljava/lang/String;

    return v1
.end method

.method public static getCacheScene()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static initScene(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm6/cpu/exception/b;->a:Ljava/lang/String;

    return-void
.end method

.method public static isForeMatchScene(Lcom/bytedance/apm6/cpu/config/c;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/cpu/a;->getInstance()Lcom/bytedance/apm6/cpu/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/a;->getCpuSceneSet()Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static isNeedSkipJudge()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/b;->a()Z

    move-result v0

    return v0
.end method

.method public static judge(Lcom/bytedance/apm6/cpu/config/c;DZ)Z
    .locals 8

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p3, :cond_8

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_4

    invoke-static {}, Lcom/bytedance/apm6/cpu/a;->getInstance()Lcom/bytedance/apm6/cpu/a;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/apm6/cpu/a;->getCpuSceneSet()Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getBackSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double v7, v5, v0

    if-gez v7, :cond_2

    goto :goto_0

    :cond_2
    cmpl-double v4, p1, v5

    if-lez v4, :cond_3

    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_0

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :cond_5
    :goto_2
    if-nez v4, :cond_7

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessBackCpuSpeed()D

    move-result-wide v0

    cmpl-double p0, p1, v0

    if-lez p0, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    move v4, v2

    :cond_7
    return v4

    :cond_8
    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_d

    invoke-static {}, Lcom/bytedance/apm6/cpu/a;->getInstance()Lcom/bytedance/apm6/cpu/a;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/apm6/cpu/a;->getCpuSceneSet()Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v4, 0x0

    :cond_9
    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getForeSceneMaxSpeedMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double v7, v5, v0

    if-gez v7, :cond_b

    goto :goto_4

    :cond_b
    cmpl-double v4, p1, v5

    if-lez v4, :cond_c

    const/4 v4, 0x1

    goto :goto_5

    :cond_c
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_9

    goto :goto_6

    :cond_d
    const/4 v4, 0x0

    :cond_e
    :goto_6
    if-nez v4, :cond_10

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessForeCpuSpeed()D

    move-result-wide v0

    cmpl-double p0, p1, v0

    if-lez p0, :cond_f

    goto :goto_7

    :cond_f
    const/4 v2, 0x0

    :goto_7
    move v4, v2

    :cond_10
    return v4
.end method
