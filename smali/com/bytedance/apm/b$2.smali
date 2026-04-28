.class final Lcom/bytedance/apm/b$2;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorEvent(Lcom/bytedance/apm/config/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/config/f;

.field final synthetic b:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/f;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$2;->a:Lcom/bytedance/apm/config/f;

    iput-object p2, p0, Lcom/bytedance/apm/b$2;->b:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/apm/b$2;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getServiceName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/apm/b$2;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getStatus()I

    move-result v2

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/bytedance/apm/b$2;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getCategory()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v0, p0, Lcom/bytedance/apm/b$2;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getMetric()Lorg/json/JSONObject;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/apm/b$2;->b:Lorg/json/JSONObject;

    invoke-static/range {v1 .. v6}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method
