.class Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;
.super Ljava/lang/Object;
.source "DirectedGraph.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;,
        Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DirectedGraph"


# instance fields
.field private final directedGraph:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            "Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public buildGraph(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->dependOns()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->dependOns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    :try_start_0
    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->dependOns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    iget-object v4, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    if-nez v4, :cond_3

    new-instance v4, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    invoke-direct {v4, p0, v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;-><init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V

    iget-object v5, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v3, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    if-nez v3, :cond_4

    new-instance v3, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    invoke-direct {v3, p0, v1}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;-><init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V

    iget-object v5, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    new-instance v5, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;

    invoke-direct {v5, p0, v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;-><init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)V

    invoke-static {v4}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$000(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$108(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const-string v1, "DirectedGraph"

    const-string v2, "\u89e3\u6790\u4efb\u52a1\u4f9d\u8d56\u5931\u8d25"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_5
    :goto_2
    iget-object v2, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    invoke-direct {v2, p0, v1}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;-><init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V

    iget-object v3, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public topologicalSort()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iget-object v2, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    invoke-static {v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$100(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$200(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "DirectedGraph"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$200(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    invoke-static {v3}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$000(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;

    invoke-static {v4}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;->access$300(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;)Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->access$106(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v4}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;->access$300(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;)Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->directedGraph:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ne v2, v1, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lcom/bytedance/ttgame/library/boot_manager/GraphicHasCircleException;

    const-string v1, "circle detected"

    invoke-direct {v0, v1}, Lcom/bytedance/ttgame/library/boot_manager/GraphicHasCircleException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
