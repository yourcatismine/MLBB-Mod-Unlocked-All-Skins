.class Lcom/bytedance/apm/internal/ApmDelegate$15;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->restart(Lcom/bytedance/apm/config/e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/config/e;

.field final synthetic b:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/config/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$15;->b:Lcom/bytedance/apm/internal/ApmDelegate;

    iput-object p2, p0, Lcom/bytedance/apm/internal/ApmDelegate$15;->a:Lcom/bytedance/apm/config/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$15;->b:Lcom/bytedance/apm/internal/ApmDelegate;

    iget-object v1, p0, Lcom/bytedance/apm/internal/ApmDelegate$15;->a:Lcom/bytedance/apm/config/e;

    invoke-static {v0, v1}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/config/e;)V

    return-void
.end method
