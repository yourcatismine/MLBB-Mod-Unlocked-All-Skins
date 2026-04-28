.class Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "WeedOutManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/consumer/slardar/weedout/c;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/consumer/slardar/weedout/c;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v3}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->a(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)I

    move-result v3

    iget-object v4, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v4}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->b(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)I

    move-result v4

    int-to-long v4, v4

    const-wide/16 v6, 0x400

    mul-long v4, v4, v6

    mul-long v4, v4, v6

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v7

    const-wide/32 v8, 0x5265c00

    if-eqz v7, :cond_0

    sget-object v7, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "start weedOut:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-long v11, v3

    mul-long v11, v11, v8

    sub-long v11, v1, v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v7, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->c(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-wide/16 v12, 0x0

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/bytedance/apm6/consumer/slardar/weedout/d;

    new-instance v15, Lcom/bytedance/apm6/consumer/slardar/weedout/a;

    invoke-direct {v15}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;-><init>()V

    invoke-interface {v14}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v14}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->a(Ljava/lang/String;)V

    invoke-interface {v14}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getSize()J

    move-result-wide v10

    invoke-virtual {v15, v10, v11}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->a(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v10

    const-string/jumbo v11, "weedOut:name:"

    if-eqz v10, :cond_1

    sget-object v10, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " beforeSize:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v9, v6

    move-object/from16 v18, v7

    invoke-virtual {v15}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->getBeforeSize()J

    move-result-wide v6

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v9, v6

    move-object/from16 v18, v7

    :goto_1
    int-to-long v6, v3

    const-wide/32 v16, 0x5265c00

    mul-long v6, v6, v16

    sub-long v6, v1, v6

    invoke-interface {v14, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->doWeedOut(J)V

    invoke-interface {v14}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getSize()J

    move-result-wide v6

    invoke-virtual {v15, v6, v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->b(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v8

    if-eqz v8, :cond_2

    sget-object v8, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " afterSize:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->getBeforeSize()J

    move-result-wide v14

    invoke-virtual {v10, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    add-long/2addr v12, v6

    move-object v6, v9

    move-object/from16 v7, v18

    const-wide/32 v8, 0x5265c00

    goto/16 :goto_0

    :cond_3
    move-object v9, v6

    :goto_2
    add-int/lit8 v3, v3, -0x1

    cmp-long v6, v12, v4

    if-lez v6, :cond_6

    if-lez v3, :cond_6

    iget-object v6, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v6}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->c(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide/16 v12, 0x0

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm6/consumer/slardar/weedout/d;

    int-to-long v10, v3

    const-wide/32 v14, 0x5265c00

    mul-long v10, v10, v14

    sub-long v10, v1, v10

    invoke-interface {v7, v10, v11}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->doWeedOut(J)V

    invoke-interface {v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getSize()J

    move-result-wide v10

    invoke-interface {v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/apm6/consumer/slardar/weedout/a;

    if-eqz v8, :cond_4

    invoke-virtual {v8, v10, v11}, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->b(J)V

    :cond_4
    invoke-interface {v7}, Lcom/bytedance/apm6/consumer/slardar/weedout/d;->getSize()J

    move-result-wide v7

    add-long/2addr v12, v7

    goto :goto_3

    :cond_5
    const-wide/32 v14, 0x5265c00

    goto :goto_2

    :cond_6
    iget-object v1, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v1}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->d(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Lcom/bytedance/apm6/consumer/slardar/weedout/b;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-static {v1}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->d(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Lcom/bytedance/apm6/consumer/slardar/weedout/b;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v2}, Lcom/bytedance/apm6/consumer/slardar/weedout/b;->onWeedOut(Ljava/util/List;)V

    :cond_7
    return-void
.end method
