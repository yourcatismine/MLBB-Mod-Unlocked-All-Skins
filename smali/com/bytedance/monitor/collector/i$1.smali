.class Lcom/bytedance/monitor/collector/i$1;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"

# interfaces
.implements Lcom/bytedance/monitor/collector/i$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/i;-><init>(IZ)V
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

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$1;->a:Lcom/bytedance/monitor/collector/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame([J)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$1;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->a(Lcom/bytedance/monitor/collector/i;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$1;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->b(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$f;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$1;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->b(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$f;->a()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    if-eqz v0, :cond_4

    iget v1, v0, Lcom/bytedance/monitor/collector/i$e;->c:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    goto :goto_0

    :cond_2
    new-instance v1, Lcom/bytedance/monitor/collector/i$d;

    invoke-direct {v1}, Lcom/bytedance/monitor/collector/i$d;-><init>()V

    if-eqz p1, :cond_3

    const/4 v3, 0x1

    aget-wide v3, p1, v3

    iput-wide v3, v1, Lcom/bytedance/monitor/collector/i$d;->a:J

    const/4 v3, 0x5

    aget-wide v3, p1, v3

    iput-wide v3, v1, Lcom/bytedance/monitor/collector/i$d;->b:J

    const/4 v3, 0x6

    aget-wide v3, p1, v3

    iput-wide v3, v1, Lcom/bytedance/monitor/collector/i$d;->c:J

    const/4 v3, 0x7

    aget-wide v3, p1, v3

    iput-wide v3, v1, Lcom/bytedance/monitor/collector/i$d;->d:J

    aget-wide v2, p1, v2

    iput-wide v2, v1, Lcom/bytedance/monitor/collector/i$d;->e:J

    :cond_3
    iput-object v1, v0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    :cond_4
    :goto_0
    return-void
.end method
