.class Lcom/bytedance/monitor/collector/i$3;
.super Lcom/bytedance/monitor/collector/a;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/i;->startDispatchMonitor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/i;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/i;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/a;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchEnd(Ljava/lang/String;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchEnd(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {p1}, Lcom/bytedance/monitor/collector/i;->i(Lcom/bytedance/monitor/collector/i;)I

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    sget-wide v0, Lcom/bytedance/monitor/collector/a;->uptime:J

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;ZJ)V

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {p1}, Lcom/bytedance/monitor/collector/i;->j(Lcom/bytedance/monitor/collector/i;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/monitor/collector/i;->b(Lcom/bytedance/monitor/collector/i;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    const-string v0, "no message running"

    invoke-static {p1, v0}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {p1, v2}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;Z)Z

    return-void
.end method

.method public dispatchStart(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;Z)Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0, p1}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchStart(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$3;->a:Lcom/bytedance/monitor/collector/i;

    sget-wide v2, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {p1, v1, v2, v3}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;ZJ)V

    return-void
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
