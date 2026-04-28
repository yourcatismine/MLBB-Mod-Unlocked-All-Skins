.class public Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor$Factory;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFlags()[Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v1, 0x0

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->access$000()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->access$100()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method public newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->access$000()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Double;

    move-result-object v1

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;->access$100()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Double;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/jcodec/containers/flv/FLVTool$ClipPacketProcessor;-><init>(Ljava/lang/Double;Ljava/lang/Double;)V

    return-object v0
.end method
