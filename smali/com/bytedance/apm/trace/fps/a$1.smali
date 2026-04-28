.class Lcom/bytedance/apm/trace/fps/a$1;
.super Ljava/lang/Object;
.source "FpsAggregateManger.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/fps/a;->aggregate(Ljava/lang/String;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:F

.field final synthetic c:Lcom/bytedance/apm/trace/fps/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/fps/a;Ljava/lang/String;F)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/a$1;->c:Lcom/bytedance/apm/trace/fps/a;

    iput-object p2, p0, Lcom/bytedance/apm/trace/fps/a$1;->a:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/apm/trace/fps/a$1;->b:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/a$1;->c:Lcom/bytedance/apm/trace/fps/a;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/a;->a(Lcom/bytedance/apm/trace/fps/a;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/a$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/trace/fps/a$a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/trace/fps/a$a;

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/a$1;->a:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/apm/trace/fps/a$1;->b:F

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/a$a;-><init>(Ljava/lang/String;F)V

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/a$1;->c:Lcom/bytedance/apm/trace/fps/a;

    invoke-static {v1}, Lcom/bytedance/apm/trace/fps/a;->a(Lcom/bytedance/apm/trace/fps/a;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/a$1;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/bytedance/apm/trace/fps/a$1;->b:F

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/trace/fps/a$a;->a(F)V

    :goto_0
    return-void
.end method
