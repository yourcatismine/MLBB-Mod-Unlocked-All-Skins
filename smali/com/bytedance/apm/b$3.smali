.class final Lcom/bytedance/apm/b$3;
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

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/f;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$3;->a:Lcom/bytedance/apm/config/f;

    iput-object p2, p0, Lcom/bytedance/apm/b$3;->b:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/bytedance/apm/b$3;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/b$3;->d:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    new-instance v8, Lcom/bytedance/apm/data/type/c;

    iget-object v0, p0, Lcom/bytedance/apm/b$3;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getServiceName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/apm/b$3;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->getStatus()I

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/bytedance/apm/b$3;->b:Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/bytedance/apm/b$3;->c:Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/bytedance/apm/b$3;->d:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/b$3;->a:Lcom/bytedance/apm/config/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/f;->isUploadImmediate()Z

    move-result v7

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/apm/data/type/c;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Z)V

    invoke-virtual {v8}, Lcom/bytedance/apm/data/type/c;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "monitorEvent"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
