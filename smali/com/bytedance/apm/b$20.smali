.class final Lcom/bytedance/apm/b$20;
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

    iput-object p1, p0, Lcom/bytedance/apm/b$20;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/b$20;->b:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/apm/b$20;->c:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/type/e;

    iget-object v2, p0, Lcom/bytedance/apm/b$20;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/b$20;->b:Ljava/lang/String;

    iget v4, p0, Lcom/bytedance/apm/b$20;->c:F

    invoke-direct {v1, v2, v3, v4}, Lcom/bytedance/apm/data/type/e;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method
