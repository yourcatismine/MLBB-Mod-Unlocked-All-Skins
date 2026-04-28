.class public final Lcom/bytedance/apm/trace/c;
.super Ljava/lang/Object;
.source "PageLoadTrace.java"


# static fields
.field private static final a:Ljava/lang/String; = "PageLoadTrace"


# instance fields
.field private b:Lcom/bytedance/apm/trace/f;

.field private c:Ljava/lang/String;

.field private d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/bytedance/apm/trace/c;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/c;->c:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/trace/c;->d:I

    return-void
.end method


# virtual methods
.method public cancelTrace()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/f;->cancelTrace()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    :cond_0
    return-void
.end method

.method public endSpan(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/apm/trace/f;->endSpan(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public endTrace(IJ)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/trace/c;->c:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/bytedance/apm/trace/f;->endTrace(ILjava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public startSpan(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/apm/trace/f;->startSpan(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public startTrace()V
    .locals 3

    new-instance v0, Lcom/bytedance/apm/trace/f;

    iget v1, p0, Lcom/bytedance/apm/trace/c;->d:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v1, "activity"

    goto :goto_0

    :cond_0
    const-string v1, "fragment"

    :goto_0
    const-string v2, "page_load_trace"

    invoke-direct {v0, v2, v1}, Lcom/bytedance/apm/trace/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/trace/c;->b:Lcom/bytedance/apm/trace/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/f;->startTrace()V

    return-void
.end method
