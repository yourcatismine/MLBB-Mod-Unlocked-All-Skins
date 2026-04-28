.class final Lcom/bytedance/crash/anr/m$3;
.super Ljava/lang/Object;
.source "LooperMonitor.java"

# interfaces
.implements Landroid/util/Printer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/m;->setMessageLogging()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public println(Ljava/lang/String;)V
    .locals 17

    invoke-static {}, Lcom/bytedance/crash/anr/m;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->d()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/anr/m;->e()J

    move-result-wide v0

    const-string v4, "no message running"

    invoke-static {v4}, Lcom/bytedance/crash/anr/m;->a(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->d()J

    move-result-wide v4

    sub-long v11, v0, v4

    cmp-long v4, v11, v2

    if-gtz v4, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/anr/m;->h()J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/16 v16, 0x0

    const/4 v6, 0x1

    const-wide/16 v7, 0x1

    cmp-long v9, v11, v7

    if-nez v9, :cond_3

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v9

    if-le v9, v6, :cond_3

    const/16 v6, 0x9

    const/16 v13, 0x9

    goto :goto_0

    :cond_3
    cmp-long v9, v11, v7

    if-nez v9, :cond_4

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v9

    if-ne v9, v6, :cond_4

    const/4 v6, 0x2

    const/4 v13, 0x2

    goto :goto_0

    :cond_4
    cmp-long v9, v11, v7

    if-lez v9, :cond_5

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v9

    if-le v9, v6, :cond_5

    const/4 v6, 0x4

    const/4 v13, 0x4

    goto :goto_0

    :cond_5
    cmp-long v9, v11, v7

    if-lez v9, :cond_6

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v7

    if-ne v7, v6, :cond_6

    const/16 v6, 0x8

    const/16 v13, 0x8

    goto :goto_0

    :cond_6
    const/4 v13, 0x0

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->i()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-static {}, Lcom/bytedance/crash/anr/m;->j()Lcom/bytedance/crash/entity/f;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/crash/anr/m;->k()J

    move-result-wide v7

    sub-long v7, v2, v7

    invoke-static {}, Lcom/bytedance/crash/anr/m;->l()J

    move-result-wide v9

    sub-long v9, v4, v9

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v14

    move-object/from16 v15, p1

    invoke-static/range {v6 .. v15}, Lcom/bytedance/crash/anr/m;->a(Lcom/bytedance/crash/entity/f;JJJIILjava/lang/String;)V

    :cond_7
    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/m;->c(J)J

    invoke-static {v4, v5}, Lcom/bytedance/crash/anr/m;->d(J)J

    invoke-static/range {v16 .. v16}, Lcom/bytedance/crash/anr/m;->b(I)I

    invoke-static {v0, v1}, Lcom/bytedance/crash/anr/m;->a(J)J

    return-void
.end method
