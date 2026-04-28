.class final Lcom/bytedance/apm/agent/monitor/a$5;
.super Ljava/lang/Object;
.source "MonitorTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/monitor/a;->reportTraceTime(Ljava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/monitor/a$5;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm/agent/monitor/a$5;->b:J

    iput-object p4, p0, Lcom/bytedance/apm/agent/monitor/a$5;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-object v0, p0, Lcom/bytedance/apm/agent/monitor/a$5;->a:Ljava/lang/String;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/monitor/a$5;->b:J

    invoke-virtual {v3, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "scene"

    iget-object v1, p0, Lcom/bytedance/apm/agent/monitor/a$5;->c:Ljava/lang/String;

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v6, Lcom/bytedance/apm/data/type/f;

    const-string v1, "page_load"

    const-string v2, "page_load"

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
