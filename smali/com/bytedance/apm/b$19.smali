.class final Lcom/bytedance/apm/b$19;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorPerformance(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lorg/json/JSONObject;

.field final synthetic e:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$19;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/b$19;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/b$19;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/b$19;->d:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/b$19;->e:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    new-instance v6, Lcom/bytedance/apm/data/type/f;

    iget-object v1, p0, Lcom/bytedance/apm/b$19;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/b$19;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/b$19;->c:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/bytedance/apm/b$19;->d:Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/bytedance/apm/b$19;->e:Lorg/json/JSONObject;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v6}, Lcom/bytedance/apm/data/type/f;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "monitorPerformance"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
