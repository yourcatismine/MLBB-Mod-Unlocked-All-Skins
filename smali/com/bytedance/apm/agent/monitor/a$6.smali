.class final Lcom/bytedance/apm/agent/monitor/a$6;
.super Ljava/lang/Object;
.source "MonitorTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/monitor/a;->monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:I

.field final synthetic g:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/monitor/a$6;->a:J

    iput-wide p3, p0, Lcom/bytedance/apm/agent/monitor/a$6;->b:J

    iput-object p5, p0, Lcom/bytedance/apm/agent/monitor/a$6;->c:Ljava/lang/String;

    iput-object p6, p0, Lcom/bytedance/apm/agent/monitor/a$6;->d:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/apm/agent/monitor/a$6;->e:Ljava/lang/String;

    iput p8, p0, Lcom/bytedance/apm/agent/monitor/a$6;->f:I

    iput-object p9, p0, Lcom/bytedance/apm/agent/monitor/a$6;->g:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    new-instance v12, Lcom/bytedance/apm/data/type/a;

    const-string v2, "api_all"

    iget-wide v3, p0, Lcom/bytedance/apm/agent/monitor/a$6;->a:J

    iget-wide v5, p0, Lcom/bytedance/apm/agent/monitor/a$6;->b:J

    iget-object v7, p0, Lcom/bytedance/apm/agent/monitor/a$6;->c:Ljava/lang/String;

    iget-object v8, p0, Lcom/bytedance/apm/agent/monitor/a$6;->d:Ljava/lang/String;

    iget-object v9, p0, Lcom/bytedance/apm/agent/monitor/a$6;->e:Ljava/lang/String;

    iget v10, p0, Lcom/bytedance/apm/agent/monitor/a$6;->f:I

    iget-object v11, p0, Lcom/bytedance/apm/agent/monitor/a$6;->g:Lorg/json/JSONObject;

    move-object v1, v12

    invoke-direct/range {v1 .. v11}, Lcom/bytedance/apm/data/type/a;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v12}, Lcom/bytedance/apm/data/pipeline/d;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
