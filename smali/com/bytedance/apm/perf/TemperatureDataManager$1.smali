.class Lcom/bytedance/apm/perf/TemperatureDataManager$1;
.super Landroid/content/BroadcastReceiver;
.source "TemperatureDataManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/i;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/apm/perf/i;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/i;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/TemperatureDataManager$1;->this$0:Lcom/bytedance/apm/perf/i;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/perf/TemperatureDataManager$1;->this$0:Lcom/bytedance/apm/perf/i;

    const-string v0, "temperature"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/bytedance/apm/perf/i;->a(Lcom/bytedance/apm/perf/i;F)F

    iget-object p1, p0, Lcom/bytedance/apm/perf/TemperatureDataManager$1;->this$0:Lcom/bytedance/apm/perf/i;

    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p1, v0}, Lcom/bytedance/apm/perf/i;->a(Lcom/bytedance/apm/perf/i;I)I

    iget-object p1, p0, Lcom/bytedance/apm/perf/TemperatureDataManager$1;->this$0:Lcom/bytedance/apm/perf/i;

    const-string v0, "plugged"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lcom/bytedance/apm/perf/i;->b(Lcom/bytedance/apm/perf/i;I)I

    return-void
.end method
