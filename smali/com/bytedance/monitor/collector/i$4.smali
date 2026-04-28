.class Lcom/bytedance/monitor/collector/i$4;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/i;->a(ZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/bytedance/monitor/collector/i;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/i;ZJJLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$4;->e:Lcom/bytedance/monitor/collector/i;

    iput-boolean p2, p0, Lcom/bytedance/monitor/collector/i$4;->a:Z

    iput-wide p3, p0, Lcom/bytedance/monitor/collector/i$4;->b:J

    iput-wide p5, p0, Lcom/bytedance/monitor/collector/i$4;->c:J

    iput-object p7, p0, Lcom/bytedance/monitor/collector/i$4;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/monitor/collector/i$4;->a:Z

    const-string v2, ","

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$4;->e:Lcom/bytedance/monitor/collector/i;

    iget-object v1, v1, Lcom/bytedance/monitor/collector/i;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i$4;->b:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i$4;->c:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",B|"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$4;->d:Ljava/lang/String;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$4;->e:Lcom/bytedance/monitor/collector/i;

    iget-object v1, v1, Lcom/bytedance/monitor/collector/i;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i$4;->b:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i$4;->c:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",E"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
