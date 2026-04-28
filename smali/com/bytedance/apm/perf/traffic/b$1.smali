.class Lcom/bytedance/apm/perf/traffic/b$1;
.super Ljava/lang/Object;
.source "BizTrafficStats.java"

# interfaces
.implements Lcom/bytedance/apm/data/pipeline/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/b;->a()V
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

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/b$1;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deliver(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b$1;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/b;->a(Lcom/bytedance/apm/perf/traffic/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b$1;->a:Lcom/bytedance/apm/perf/traffic/b;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/perf/traffic/b;->httpApiTrafficStats(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
