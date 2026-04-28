.class final Lcom/bytedance/apm/agent/monitor/a$1;
.super Ljava/lang/Object;
.source "MonitorTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/monitor/a;->monitorUIAction(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/monitor/a$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/agent/monitor/a$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/agent/monitor/a$1;->c:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/type/g;

    iget-object v2, p0, Lcom/bytedance/apm/agent/monitor/a$1;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/agent/monitor/a$1;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/agent/monitor/a$1;->c:Lorg/json/JSONObject;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/bytedance/apm/data/type/g;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
