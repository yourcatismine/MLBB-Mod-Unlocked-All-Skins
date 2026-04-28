.class Lcom/bytedance/monitor/collector/i$f;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "f"
.end annotation


# instance fields
.field a:I

.field b:I

.field c:Lcom/bytedance/monitor/collector/i$e;

.field d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/i$e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    iput p1, p0, Lcom/bytedance/monitor/collector/i$f;->a:I

    return-void
.end method


# virtual methods
.method a()Lcom/bytedance/monitor/collector/i$e;
    .locals 2

    iget v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/monitor/collector/i$e;

    return-object v0
.end method

.method a(I)Lcom/bytedance/monitor/collector/i$e;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->c:Lcom/bytedance/monitor/collector/i$e;

    if-eqz v0, :cond_0

    iput p1, v0, Lcom/bytedance/monitor/collector/i$e;->c:I

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$f;->c:Lcom/bytedance/monitor/collector/i$e;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->c:Lcom/bytedance/monitor/collector/i$e;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/monitor/collector/i$e;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/i$e;-><init>()V

    iput p1, v0, Lcom/bytedance/monitor/collector/i$e;->c:I

    move-object p1, v0

    :goto_0
    return-object p1
.end method

.method a(Lcom/bytedance/monitor/collector/i$e;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/bytedance/monitor/collector/i$f;->a:I

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/monitor/collector/i$e;

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$e;->b()V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$f;->c:Lcom/bytedance/monitor/collector/i$e;

    iget v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    :goto_0
    invoke-static {}, Lcom/bytedance/apm/logging/a;->isFeedbackALogEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/i$e;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/i$e;->toLog()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/monitor/collector/i$f$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/monitor/collector/i$f$1;-><init>(Lcom/bytedance/monitor/collector/i$f;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method b()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/i$e;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/monitor/collector/i$f;->a:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    add-int/lit8 v1, v1, -0x1

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/i$e;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget v1, p0, Lcom/bytedance/monitor/collector/i$f;->b:I

    add-int/lit8 v1, v1, -0x1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/i$e;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$f;->d:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method
