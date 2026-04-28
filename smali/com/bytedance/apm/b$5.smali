.class final Lcom/bytedance/apm/b$5;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lorg/json/JSONObject;

.field final synthetic e:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$5;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/b$5;->b:I

    iput-object p3, p0, Lcom/bytedance/apm/b$5;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/b$5;->d:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/b$5;->e:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    new-instance v7, Lcom/bytedance/apm/data/type/c;

    iget-object v1, p0, Lcom/bytedance/apm/b$5;->a:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/apm/b$5;->b:I

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/bytedance/apm/b$5;->c:Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/bytedance/apm/b$5;->d:Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/bytedance/apm/b$5;->e:Lorg/json/JSONObject;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/data/type/c;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v7}, Lcom/bytedance/apm/data/type/c;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "monitorStatusAndEvent"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
