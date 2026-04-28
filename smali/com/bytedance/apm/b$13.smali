.class final Lcom/bytedance/apm/b$13;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorExceptionLog(Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$13;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/b$13;->b:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/bytedance/apm/data/type/d;

    iget-object v1, p0, Lcom/bytedance/apm/b$13;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/b$13;->b:Lorg/json/JSONObject;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/data/type/d;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "monitorExceptionLog"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
