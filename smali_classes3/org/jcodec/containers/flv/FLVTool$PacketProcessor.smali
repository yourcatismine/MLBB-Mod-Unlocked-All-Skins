.class public interface abstract Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
.super Ljava/lang/Object;
.source "FLVTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PacketProcessor"
.end annotation


# virtual methods
.method public abstract finish(Lorg/jcodec/containers/flv/FLVWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract hasOutput()Z
.end method

.method public abstract processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
