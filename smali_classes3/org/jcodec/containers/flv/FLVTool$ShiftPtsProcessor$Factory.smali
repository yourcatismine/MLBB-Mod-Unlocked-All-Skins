.class public Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor$Factory;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;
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

    const/4 v0, 0x3

    new-array v0, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v1, 0x0

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$200()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$300()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$400()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method public newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    .locals 5

    new-instance v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$200()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$300()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->access$400()Lorg/jcodec/common/tools/MainUtils$Flag;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1, v4, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {v0, v1, v3, p1}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;-><init>(ILjava/lang/Integer;Z)V

    return-object v0
.end method
