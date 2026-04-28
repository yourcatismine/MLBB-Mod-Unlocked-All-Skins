.class Lcom/bytedance/apm/l$1;
.super Ljava/lang/Object;
.source "MonitorCoreExceptionManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/d$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/l;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/l;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/l;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/l$1;->a:Lcom/bytedance/apm/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/l$1;->a:Lcom/bytedance/apm/l;

    invoke-static {v0}, Lcom/bytedance/apm/l;->a(Lcom/bytedance/apm/l;)Lcom/bytedance/apm/l$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l$1;->a:Lcom/bytedance/apm/l;

    invoke-static {v0}, Lcom/bytedance/apm/l;->a(Lcom/bytedance/apm/l;)Lcom/bytedance/apm/l$a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/apm/l$a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
