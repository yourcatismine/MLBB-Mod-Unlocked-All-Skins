.class Lcom/bytedance/apm/config/i$2;
.super Ljava/lang/Object;
.source "SlardarConfigFetcher.java"

# interfaces
.implements Lcom/bytedance/monitor/collector/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/config/i;->a(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/config/i;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/i;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/i$2;->a:Lcom/bytedance/apm/config/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public reportCost(J)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/config/i$2$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/config/i$2$1;-><init>(Lcom/bytedance/apm/config/i$2;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method
