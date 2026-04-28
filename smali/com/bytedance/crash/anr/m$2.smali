.class final Lcom/bytedance/crash/anr/m$2;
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
    .locals 18

    invoke-static {}, Lcom/bytedance/crash/anr/m;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/bytedance/crash/anr/m;->a(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-static {v1}, Lcom/bytedance/crash/anr/m;->a(Z)Z

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/anr/m;->a(I)I

    invoke-static {}, Lcom/bytedance/crash/anr/m;->c()V

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/anr/m;->d()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    const-wide/16 v6, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    invoke-static {v6, v7}, Lcom/bytedance/crash/anr/m;->a(J)J

    invoke-static {v6, v7}, Lcom/bytedance/crash/anr/m;->b(J)J

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/anr/m;->e()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/m;->b(J)J

    invoke-static {}, Lcom/bytedance/crash/anr/m;->d()J

    move-result-wide v4

    sub-long v13, v2, v4

    cmp-long v0, v13, v6

    if-gtz v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/anr/m;->f()I

    goto :goto_1

    :cond_3
    const-wide/16 v4, 0x1

    cmp-long v0, v13, v4

    if-nez v0, :cond_6

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v0

    if-le v0, v1, :cond_4

    const/4 v0, 0x7

    const/4 v15, 0x7

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v0

    if-ne v0, v1, :cond_5

    const/4 v0, 0x3

    const/4 v15, 0x3

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    const/4 v15, 0x0

    goto :goto_0

    :cond_6
    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v0

    if-le v0, v1, :cond_7

    const/4 v0, 0x5

    const/4 v15, 0x5

    goto :goto_0

    :cond_7
    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v0

    if-ne v0, v1, :cond_8

    const/4 v0, 0x6

    const/4 v15, 0x6

    goto :goto_0

    :cond_8
    const/4 v15, 0x1

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->h()J

    move-result-wide v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-static {}, Lcom/bytedance/crash/anr/m;->i()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {}, Lcom/bytedance/crash/anr/m;->j()Lcom/bytedance/crash/entity/f;

    move-result-object v8

    invoke-static {}, Lcom/bytedance/crash/anr/m;->k()J

    move-result-wide v9

    sub-long v9, v4, v9

    invoke-static {}, Lcom/bytedance/crash/anr/m;->l()J

    move-result-wide v11

    sub-long v11, v6, v11

    invoke-static {}, Lcom/bytedance/crash/anr/m;->g()I

    move-result v16

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/bytedance/crash/anr/m;->a(Lcom/bytedance/crash/entity/f;JJJIILjava/lang/String;)V

    :cond_9
    invoke-static {v4, v5}, Lcom/bytedance/crash/anr/m;->c(J)J

    invoke-static {v6, v7}, Lcom/bytedance/crash/anr/m;->d(J)J

    invoke-static {v1}, Lcom/bytedance/crash/anr/m;->b(I)I

    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/m;->a(J)J

    :goto_1
    return-void
.end method
