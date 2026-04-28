.class Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;
.super Ljava/lang/Object;
.source "DirectedGraph.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Edge"
.end annotation


# instance fields
.field private final endVertex:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

.field final synthetic this$0:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;


# direct methods
.method public constructor <init>(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;->this$0:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;->endVertex:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    return-void
.end method

.method static synthetic access$300(Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;)Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Edge;->endVertex:Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph$Vertex;

    return-object p0
.end method
