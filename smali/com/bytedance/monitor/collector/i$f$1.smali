.class Lcom/bytedance/monitor/collector/i$f$1;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/i$f;->a(Lcom/bytedance/monitor/collector/i$e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/monitor/collector/i$f;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/i$f;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$f$1;->b:Lcom/bytedance/monitor/collector/i$f;

    iput-object p2, p0, Lcom/bytedance/monitor/collector/i$f$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "block_looper_info"

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f$1;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
