.class final Lcom/bytedance/apm/b$21;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorDirectOnTimer(Ljava/lang/String;Ljava/lang/String;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:F


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$21;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/b$21;->b:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/apm/b$21;->c:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Lcom/bytedance/apm/data/type/e;

    iget-object v1, p0, Lcom/bytedance/apm/b$21;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/b$21;->b:Ljava/lang/String;

    iget v3, p0, Lcom/bytedance/apm/b$21;->c:F

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/apm/data/type/e;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    invoke-virtual {v0}, Lcom/bytedance/apm/data/type/e;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "monitorDirectOnTimer"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
