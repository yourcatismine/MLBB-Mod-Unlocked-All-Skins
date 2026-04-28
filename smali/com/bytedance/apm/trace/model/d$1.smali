.class Lcom/bytedance/apm/trace/model/d$1;
.super Ljava/lang/Object;
.source "TracingSpan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/model/d;->endWindowSpan(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/trace/model/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/model/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/d$1;->a:Lcom/bytedance/apm/trace/model/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d$1;->a:Lcom/bytedance/apm/trace/model/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/model/d;->d(Lcom/bytedance/apm/trace/model/d;)Lcom/bytedance/apm/trace/model/a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/d$1;->a:Lcom/bytedance/apm/trace/model/d;

    invoke-static {v1}, Lcom/bytedance/apm/trace/model/d;->a(Lcom/bytedance/apm/trace/model/d;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/apm/trace/model/d$1;->a:Lcom/bytedance/apm/trace/model/d;

    invoke-static {v3}, Lcom/bytedance/apm/trace/model/d;->b(Lcom/bytedance/apm/trace/model/d;)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/apm/trace/model/d$1;->a:Lcom/bytedance/apm/trace/model/d;

    invoke-static {v4}, Lcom/bytedance/apm/trace/model/d;->c(Lcom/bytedance/apm/trace/model/d;)Z

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/bytedance/apm/trace/model/a;->finishSpan(JLorg/json/JSONObject;Z)V

    return-void
.end method
