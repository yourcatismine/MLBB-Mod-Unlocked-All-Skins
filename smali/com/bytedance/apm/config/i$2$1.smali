.class Lcom/bytedance/apm/config/i$2$1;
.super Ljava/lang/Object;
.source "SlardarConfigFetcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/config/i$2;->reportCost(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/bytedance/apm/config/i$2;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/i$2;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/i$2$1;->b:Lcom/bytedance/apm/config/i$2;

    iput-wide p2, p0, Lcom/bytedance/apm/config/i$2$1;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "looper_monitor"

    iget-wide v2, p0, Lcom/bytedance/apm/config/i$2$1;->a:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "is_main_process"

    iget-object v3, p0, Lcom/bytedance/apm/config/i$2$1;->b:Lcom/bytedance/apm/config/i$2;

    iget-object v3, v3, Lcom/bytedance/apm/config/i$2;->a:Lcom/bytedance/apm/config/i;

    invoke-static {v3}, Lcom/bytedance/apm/config/i;->b(Lcom/bytedance/apm/config/i;)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "apm_cost"

    const/4 v3, 0x0

    invoke-static {v2, v1, v0, v3}, Lcom/bytedance/apm/b;->monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
