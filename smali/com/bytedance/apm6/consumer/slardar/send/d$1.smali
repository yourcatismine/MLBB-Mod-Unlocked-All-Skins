.class Lcom/bytedance/apm6/consumer/slardar/send/d$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "LogSender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/consumer/slardar/send/d;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/consumer/slardar/send/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/consumer/slardar/send/d;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$1;->a:Lcom/bytedance/apm6/consumer/slardar/send/d;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$1;->a:Lcom/bytedance/apm6/consumer/slardar/send/d;

    invoke-static {v2}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a(Lcom/bytedance/apm6/consumer/slardar/send/d;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$1;->a:Lcom/bytedance/apm6/consumer/slardar/send/d;

    invoke-static {v2}, Lcom/bytedance/apm6/consumer/slardar/send/d;->b(Lcom/bytedance/apm6/consumer/slardar/send/d;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$1;->a:Lcom/bytedance/apm6/consumer/slardar/send/d;

    invoke-static {v0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->c(Lcom/bytedance/apm6/consumer/slardar/send/d;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v2, "send"

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$1;->a:Lcom/bytedance/apm6/consumer/slardar/send/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a(Lcom/bytedance/apm6/consumer/slardar/send/d;J)J

    :cond_0
    return-void
.end method
