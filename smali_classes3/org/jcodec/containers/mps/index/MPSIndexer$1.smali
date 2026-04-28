.class Lorg/jcodec/containers/mps/index/MPSIndexer$1;
.super Lorg/jcodec/common/io/NIOUtils$FileReader;
.source "MPSIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/containers/mps/index/MPSIndexer;->newReader()Lorg/jcodec/common/io/NIOUtils$FileReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jcodec/containers/mps/index/MPSIndexer;


# direct methods
.method constructor <init>(Lorg/jcodec/containers/mps/index/MPSIndexer;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MPSIndexer$1;->this$0:Lorg/jcodec/containers/mps/index/MPSIndexer;

    invoke-direct {p0}, Lorg/jcodec/common/io/NIOUtils$FileReader;-><init>()V

    return-void
.end method


# virtual methods
.method protected data(Ljava/nio/ByteBuffer;J)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSIndexer$1;->this$0:Lorg/jcodec/containers/mps/index/MPSIndexer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/jcodec/containers/mps/index/MPSIndexer;->analyseBuffer(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method protected done()V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSIndexer$1;->this$0:Lorg/jcodec/containers/mps/index/MPSIndexer;

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MPSIndexer;->finishAnalyse()V

    return-void
.end method
