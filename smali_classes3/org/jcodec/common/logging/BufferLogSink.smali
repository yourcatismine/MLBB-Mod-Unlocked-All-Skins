.class public Lorg/jcodec/common/logging/BufferLogSink;
.super Ljava/lang/Object;
.source "BufferLogSink.java"

# interfaces
.implements Lorg/jcodec/common/logging/LogSink;


# instance fields
.field private messages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/logging/Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/common/logging/BufferLogSink;->messages:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getMessages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/logging/Message;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/logging/BufferLogSink;->messages:Ljava/util/List;

    return-object v0
.end method

.method public postMessage(Lorg/jcodec/common/logging/Message;)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/logging/BufferLogSink;->messages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
