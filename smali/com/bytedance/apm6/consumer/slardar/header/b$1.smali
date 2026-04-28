.class Lcom/bytedance/apm6/consumer/slardar/header/b$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "HeaderManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/consumer/slardar/header/b;->a(Lcom/bytedance/apm6/consumer/slardar/header/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/listener/d;

.field final synthetic b:Lcom/bytedance/apm6/consumer/slardar/header/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/consumer/slardar/header/b;Lcom/bytedance/apm/listener/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->b:Lcom/bytedance/apm6/consumer/slardar/header/b;

    iput-object p2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->a:Lcom/bytedance/apm/listener/d;

    invoke-direct {p0}, Lcom/bytedance/apm6/util/timetask/a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->a:Lcom/bytedance/apm/listener/d;

    invoke-interface {v0}, Lcom/bytedance/apm/listener/d;->getNtpTime()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->b:Lcom/bytedance/apm6/consumer/slardar/header/b;

    invoke-static {v2, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/header/b;->a(Lcom/bytedance/apm6/consumer/slardar/header/b;J)J

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->b:Lcom/bytedance/apm6/consumer/slardar/header/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-static {v2, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/header/b;->b(Lcom/bytedance/apm6/consumer/slardar/header/b;J)J

    :cond_0
    const-class v0, Lcom/bytedance/apm6/consumer/slardar/header/b;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->b:Lcom/bytedance/apm6/consumer/slardar/header/b;

    invoke-static {v2}, Lcom/bytedance/apm6/consumer/slardar/header/b;->a(Lcom/bytedance/apm6/consumer/slardar/header/b;)Lcom/bytedance/apm6/util/timetask/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/b$1;->b:Lcom/bytedance/apm6/consumer/slardar/header/b;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/bytedance/apm6/consumer/slardar/header/b;->a(Lcom/bytedance/apm6/consumer/slardar/header/b;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
