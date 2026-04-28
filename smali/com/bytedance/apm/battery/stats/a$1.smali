.class Lcom/bytedance/apm/battery/stats/a$1;
.super Ljava/lang/Object;
.source "AbsBatteryTimeStats.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/battery/stats/a;->a(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:J

.field final synthetic c:Lcom/bytedance/apm/battery/stats/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/stats/a;ZJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/stats/a$1;->c:Lcom/bytedance/apm/battery/stats/a;

    iput-boolean p2, p0, Lcom/bytedance/apm/battery/stats/a$1;->a:Z

    iput-wide p3, p0, Lcom/bytedance/apm/battery/stats/a$1;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v7, Lcom/bytedance/apm/entity/b;

    iget-boolean v1, p0, Lcom/bytedance/apm/battery/stats/a$1;->a:Z

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/a$1;->c:Lcom/bytedance/apm/battery/stats/a;

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/stats/a;->getType()Ljava/lang/String;

    move-result-object v4

    iget-wide v5, p0, Lcom/bytedance/apm/battery/stats/a$1;->b:J

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    return-void
.end method
