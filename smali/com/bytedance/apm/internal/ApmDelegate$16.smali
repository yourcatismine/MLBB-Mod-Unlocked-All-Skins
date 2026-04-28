.class Lcom/bytedance/apm/internal/ApmDelegate$16;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Lcom/bytedance/apm/l$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$16;->a:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public directReportError(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/article/common/monitor/stack/c;->directReport(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/article/common/monitor/stack/c;->directReport(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/stack/b;->ensureNotReachHere(Ljava/lang/String;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/article/common/monitor/stack/b;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1, p2, p3}, Lcom/bytedance/article/common/monitor/stack/b;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
