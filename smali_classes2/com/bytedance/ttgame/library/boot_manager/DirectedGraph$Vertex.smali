.class Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;
.super Ljava/lang/Object;
.source "DirectedGraph.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Vertex"
.end annotation


# instance fields
.field private final adjEdges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;",
            ">;"
        }
    .end annotation
.end field

.field private final content:Lcom/bytedance/ttgame/library/boot_manager/BootTask;

.field private inDegree:I

.field final synthetic this$0:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;


# direct methods
.method public constructor <init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->this$0:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->content:Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->adjEdges:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->adjEdges:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    return p0
.end method

.method static synthetic access$106(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    return v0
.end method

.method static synthetic access$108(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->inDegree:I

    return v0
.end method

.method static synthetic access$200(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)Lcom/bytedance/ttgame/library/boot_manager/BootTask;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;->content:Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    return-object p0
.end method
