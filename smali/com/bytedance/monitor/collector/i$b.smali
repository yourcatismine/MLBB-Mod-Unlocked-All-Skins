.class Lcom/bytedance/monitor/collector/i$b;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field final a:I

.field b:Lcom/bytedance/monitor/collector/i$a;

.field final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/i$a;",
            ">;"
        }
    .end annotation
.end field

.field private d:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    iput p1, p0, Lcom/bytedance/monitor/collector/i$b;->a:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method a()Lcom/bytedance/monitor/collector/i$a;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$b;->b:Lcom/bytedance/monitor/collector/i$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->b:Lcom/bytedance/monitor/collector/i$a;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/monitor/collector/i$a;

    invoke-direct {v0, v1}, Lcom/bytedance/monitor/collector/i$a;-><init>(Lcom/bytedance/monitor/collector/i$1;)V

    :goto_0
    return-object v0
.end method

.method a(Lcom/bytedance/monitor/collector/i$a;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/bytedance/monitor/collector/i$b;->a:I

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/i$a;->a()V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$b;->b:Lcom/bytedance/monitor/collector/i$a;

    iget p1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    :goto_0
    return-void
.end method

.method b()Lcom/bytedance/monitor/collector/i$a;
    .locals 2

    iget v0, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/monitor/collector/i$a;

    return-object v0

    :cond_0
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/monitor/collector/i$a;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method c()Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/monitor/collector/i$b;->a:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    add-int/lit8 v1, v1, -0x1

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/i$a;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget v1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    add-int/lit8 v1, v1, -0x1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i$a;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i$a;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method d()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/i$a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/bytedance/monitor/collector/i$b;->a:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    add-int/lit8 v1, v1, -0x1

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/i$a;->b()Lcom/bytedance/monitor/collector/i$a;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget v1, p0, Lcom/bytedance/monitor/collector/i$b;->d:I

    add-int/lit8 v1, v1, -0x1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i$a;->b()Lcom/bytedance/monitor/collector/i$a;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$b;->c:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/i$a;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i$a;->b()Lcom/bytedance/monitor/collector/i$a;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method
