.class final Lcom/bytedance/apm/agent/monitor/a$2;
.super Ljava/lang/Object;
.source "MonitorTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/monitor/a;->monitorPerformance(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lorg/json/JSONObject;

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/monitor/a$2;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/agent/monitor/a$2;->b:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/bytedance/apm/agent/monitor/a$2;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/agent/monitor/a$2;->d:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    new-instance v6, Lcom/bytedance/apm/data/type/f;

    iget-object v1, p0, Lcom/bytedance/apm/agent/monitor/a$2;->a:Ljava/lang/String;

    const-string v2, ""

    iget-object v3, p0, Lcom/bytedance/apm/agent/monitor/a$2;->b:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/bytedance/apm/agent/monitor/a$2;->c:Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/bytedance/apm/agent/monitor/a$2;->d:Lorg/json/JSONObject;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
