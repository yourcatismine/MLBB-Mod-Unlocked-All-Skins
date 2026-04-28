.class Lcom/bytedance/apm/data/a$1;
.super Ljava/lang/Object;
.source "BaseDataPipeline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/data/a;->handle(Lcom/bytedance/apm/data/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/data/b;

.field final synthetic b:Lcom/bytedance/apm/data/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/data/a;Lcom/bytedance/apm/data/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/a$1;->b:Lcom/bytedance/apm/data/a;

    iput-object p2, p0, Lcom/bytedance/apm/data/a$1;->a:Lcom/bytedance/apm/data/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/a$1;->b:Lcom/bytedance/apm/data/a;

    iget-object v1, p0, Lcom/bytedance/apm/data/a$1;->a:Lcom/bytedance/apm/data/b;

    invoke-static {v0, v1}, Lcom/bytedance/apm/data/a;->a(Lcom/bytedance/apm/data/a;Lcom/bytedance/apm/data/b;)V

    return-void
.end method
