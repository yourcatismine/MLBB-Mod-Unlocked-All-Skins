.class public Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor$Factory;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;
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
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method

.method public newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    .locals 0

    new-instance p1, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;

    invoke-direct {p1}, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;-><init>()V

    return-object p1
.end method
