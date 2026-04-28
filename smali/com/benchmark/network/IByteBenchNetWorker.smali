.class public interface abstract Lcom/benchmark/network/IByteBenchNetWorker;
.super Ljava/lang/Object;
.source "IByteBenchNetWorker.java"


# virtual methods
.method public abstract downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract execute(Lcom/benchmark/network/ByteBenchRequest;Lcom/benchmark/network/ByteBenchResponse;)Ljava/io/ByteArrayOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
