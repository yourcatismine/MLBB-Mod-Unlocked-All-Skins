.class Lcom/bytedance/apm/trace/api/d$2;
.super Ljava/lang/Object;
.source "TracingContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/api/d;->end(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/bytedance/apm/trace/api/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/api/d;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/api/d$2;->b:Lcom/bytedance/apm/trace/api/d;

    iput-wide p2, p0, Lcom/bytedance/apm/trace/api/d$2;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d$2;->b:Lcom/bytedance/apm/trace/api/d;

    invoke-static {v0}, Lcom/bytedance/apm/trace/api/d;->a(Lcom/bytedance/apm/trace/api/d;)Lcom/bytedance/apm/trace/model/a;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/apm/trace/api/d$2;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/trace/model/a;->endTrace(J)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d$2;->b:Lcom/bytedance/apm/trace/api/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/apm/trace/api/d;->a(Lcom/bytedance/apm/trace/api/d;Lcom/bytedance/apm/trace/model/a;)Lcom/bytedance/apm/trace/model/a;

    return-void
.end method
