.class public interface abstract Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;
.super Ljava/lang/Object;
.source "FLVTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PacketProcessorFactory"
.end annotation


# virtual methods
.method public abstract getFlags()[Lorg/jcodec/common/tools/MainUtils$Flag;
.end method

.method public abstract newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
.end method
