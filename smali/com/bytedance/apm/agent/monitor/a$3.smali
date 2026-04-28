.class final Lcom/bytedance/apm/agent/monitor/a$3;
.super Ljava/lang/Object;
.source "MonitorTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/monitor/a;->monitorStart(Lorg/json/JSONObject;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/monitor/a$3;->a:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/bytedance/apm/agent/monitor/a$3;->b:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    new-instance v6, Lcom/bytedance/apm/data/type/f;

    const-string v1, "start"

    const-string v2, ""

    iget-object v3, p0, Lcom/bytedance/apm/agent/monitor/a$3;->a:Lorg/json/JSONObject;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/bytedance/apm/agent/monitor/a$3;->b:Lorg/json/JSONObject;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
