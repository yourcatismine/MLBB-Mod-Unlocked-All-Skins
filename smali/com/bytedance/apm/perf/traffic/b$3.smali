.class Lcom/bytedance/apm/perf/traffic/b$3;
.super Ljava/lang/Object;
.source "BizTrafficStats.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/b;->trafficStats(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/bytedance/apm/perf/traffic/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/b$3;->d:Lcom/bytedance/apm/perf/traffic/b;

    iput-object p2, p0, Lcom/bytedance/apm/perf/traffic/b$3;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm/perf/traffic/b$3;->b:J

    iput-object p5, p0, Lcom/bytedance/apm/perf/traffic/b$3;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/b$3;->d:Lcom/bytedance/apm/perf/traffic/b;

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/b$3;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/apm/perf/traffic/b$3;->b:J

    iget-object v4, p0, Lcom/bytedance/apm/perf/traffic/b$3;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/apm/perf/traffic/b;->a(Lcom/bytedance/apm/perf/traffic/b;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method
