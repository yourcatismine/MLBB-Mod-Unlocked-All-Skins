.class Lcom/bytedance/apm/perf/traffic/b$2;
.super Ljava/lang/Object;
.source "BizTrafficStats.java"

# interfaces
.implements Lcom/bytedance/apm/data/pipeline/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/b;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/traffic/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/traffic/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/b$2;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deliver(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/b$2;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-static {p1}, Lcom/bytedance/apm/perf/traffic/b;->a(Lcom/bytedance/apm/perf/traffic/b;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "image_monitor_v2"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/b$2;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-virtual {p1, p3}, Lcom/bytedance/apm/perf/traffic/b;->httpImageApiTrafficStats(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
