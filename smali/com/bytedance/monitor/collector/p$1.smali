.class Lcom/bytedance/monitor/collector/p$1;
.super Ljava/lang/Object;
.source "ProcMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/p;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/p;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/p$1;->a:Lcom/bytedance/monitor/collector/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/p$1;->a:Lcom/bytedance/monitor/collector/p;

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/p;->collect()V

    return-void
.end method
