.class public Lcom/bytedance/apm6/fd/d;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "FdEvent.java"


# static fields
.field private static final j:Ljava/lang/String; = "fd"

.field private static final k:Ljava/lang/String; = "fd_count"

.field private static final l:Ljava/lang/String; = "fd_detail"


# instance fields
.field private m:I

.field private n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private o:Z


# direct methods
.method public constructor <init>(ILjava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    iput p1, p0, Lcom/bytedance/apm6/fd/d;->m:I

    iput-object p2, p0, Lcom/bytedance/apm6/fd/d;->n:Ljava/util/List;

    iput-boolean p3, p0, Lcom/bytedance/apm6/fd/d;->o:Z

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "fd"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 3

    invoke-super {p0}, Lcom/bytedance/apm6/perf/base/model/b;->c()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object v0, v1

    :cond_0
    const-string v1, "is_front"

    iget-boolean v2, p0, Lcom/bytedance/apm6/fd/d;->o:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method protected d()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "fd_count"

    iget v2, p0, Lcom/bytedance/apm6/fd/d;->m:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm6/fd/d;->n:Ljava/util/List;

    invoke-static {v1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "fd_detail"

    iget-object v2, p0, Lcom/bytedance/apm6/fd/d;->n:Ljava/util/List;

    const-string v3, "\n"

    invoke-static {v2, v3}, Lcom/bytedance/apm6/util/g;->listToString(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method protected getFilters()Lorg/json/JSONObject;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
