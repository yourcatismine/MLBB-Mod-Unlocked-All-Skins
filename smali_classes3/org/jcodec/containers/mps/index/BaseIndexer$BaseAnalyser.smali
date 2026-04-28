.class public abstract Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;
.super Ljava/lang/Object;
.source "BaseIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/BaseIndexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "BaseAnalyser"
.end annotation


# instance fields
.field protected dur:Lorg/jcodec/common/IntArrayList;

.field protected pts:Lorg/jcodec/common/IntArrayList;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    const v1, 0x3d090

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    return-void
.end method


# virtual methods
.method public estimateSize()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->size()I

    move-result v0

    shl-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public abstract finishAnalyse()V
.end method

.method public abstract pkt(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mps/PESPacket;)V
.end method

.method public abstract serialize(I)Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;
.end method
