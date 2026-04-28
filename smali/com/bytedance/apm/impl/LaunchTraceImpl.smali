.class public Lcom/bytedance/apm/impl/LaunchTraceImpl;
.super Ljava/lang/Object;
.source "LaunchTraceImpl.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/ILaunchTrace;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelTrace()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/trace/b;->cancelTrace()V

    return-void
.end method

.method public endSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm/trace/b;->endSpan(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public endTrace(ILjava/lang/String;J)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/apm/trace/b;->endTrace(ILjava/lang/String;J)V

    return-void
.end method

.method public startSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm/trace/b;->startSpan(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public startTrace()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/trace/b;->startTrace()V

    return-void
.end method
