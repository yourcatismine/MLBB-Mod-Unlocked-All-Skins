.class Lcom/bytedance/apm/internal/ApmDelegate$13;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Lcom/bytedance/perf/monitor/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/trace/c;

.field final synthetic b:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;Lcom/bytedance/apm/block/trace/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$13;->b:Lcom/bytedance/apm/internal/ApmDelegate;

    iput-object p2, p0, Lcom/bytedance/apm/internal/ApmDelegate$13;->a:Lcom/bytedance/apm/block/trace/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doBlock(JZ)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$13;->a:Lcom/bytedance/apm/block/trace/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/apm/block/trace/c;->doBlock(JZ)V

    return-void
.end method
