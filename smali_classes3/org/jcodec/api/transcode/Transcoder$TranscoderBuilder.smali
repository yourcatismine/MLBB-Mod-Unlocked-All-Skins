.class public Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
.super Ljava/lang/Object;
.source "Transcoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/Transcoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranscoderBuilder"
.end annotation


# instance fields
.field private audioMappings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Transcoder$Mapping;",
            ">;"
        }
    .end annotation
.end field

.field private filters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;>;"
        }
    .end annotation
.end field

.field private maxFrames:Lorg/jcodec/common/IntArrayList;

.field private seekFrames:Lorg/jcodec/common/IntArrayList;

.field private sink:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Sink;",
            ">;"
        }
    .end annotation
.end field

.field private source:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Source;",
            ">;"
        }
    .end annotation
.end field

.field private videoMappings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/Transcoder$Mapping;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->source:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->sink:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->filters:Ljava/util/List;

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->seekFrames:Lorg/jcodec/common/IntArrayList;

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->maxFrames:Lorg/jcodec/common/IntArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->videoMappings:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->audioMappings:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addFilter(ILorg/jcodec/api/transcode/Filter;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->filters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addSink(Lorg/jcodec/api/transcode/Sink;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->sink:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->videoMappings:Ljava/util/List;

    new-instance v0, Lorg/jcodec/api/transcode/Transcoder$Mapping;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/jcodec/api/transcode/Transcoder$Mapping;-><init>(IZ)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->audioMappings:Ljava/util/List;

    new-instance v0, Lorg/jcodec/api/transcode/Transcoder$Mapping;

    invoke-direct {v0, v1, v1}, Lorg/jcodec/api/transcode/Transcoder$Mapping;-><init>(IZ)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->filters:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addSource(Lorg/jcodec/api/transcode/Source;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->source:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->seekFrames:Lorg/jcodec/common/IntArrayList;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object p1, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->maxFrames:Lorg/jcodec/common/IntArrayList;

    const v0, 0x7fffffff

    invoke-virtual {p1, v0}, Lorg/jcodec/common/IntArrayList;->add(I)V

    return-object p0
.end method

.method public create()Lorg/jcodec/api/transcode/Transcoder;
    .locals 11

    new-instance v9, Lorg/jcodec/api/transcode/Transcoder;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->source:Ljava/util/List;

    const/4 v1, 0x0

    new-array v2, v1, [Lorg/jcodec/api/transcode/Source;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [Lorg/jcodec/api/transcode/Source;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->sink:Ljava/util/List;

    new-array v3, v1, [Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/jcodec/api/transcode/Sink;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->videoMappings:Ljava/util/List;

    new-array v4, v1, [Lorg/jcodec/api/transcode/Transcoder$Mapping;

    invoke-interface {v0, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Lorg/jcodec/api/transcode/Transcoder$Mapping;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->audioMappings:Ljava/util/List;

    new-array v5, v1, [Lorg/jcodec/api/transcode/Transcoder$Mapping;

    invoke-interface {v0, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, [Lorg/jcodec/api/transcode/Transcoder$Mapping;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->filters:Ljava/util/List;

    new-array v1, v1, [Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [Ljava/util/List;

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->seekFrames:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v7

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->maxFrames:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v8

    const/4 v10, 0x0

    move-object v0, v9

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v10

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/api/transcode/Transcoder;-><init>([Lorg/jcodec/api/transcode/Source;[Lorg/jcodec/api/transcode/Sink;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Lorg/jcodec/api/transcode/Transcoder$Mapping;[Ljava/util/List;[I[ILorg/jcodec/api/transcode/Transcoder$1;)V

    return-object v9
.end method

.method public setAudioMapping(IIZ)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->audioMappings:Ljava/util/List;

    new-instance v1, Lorg/jcodec/api/transcode/Transcoder$Mapping;

    invoke-direct {v1, p1, p3}, Lorg/jcodec/api/transcode/Transcoder$Mapping;-><init>(IZ)V

    invoke-interface {v0, p2, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setMaxFrames(II)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->maxFrames:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/IntArrayList;->set(II)V

    return-object p0
.end method

.method public setSeekFrames(II)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->seekFrames:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/IntArrayList;->set(II)V

    return-object p0
.end method

.method public setVideoMapping(IIZ)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->videoMappings:Ljava/util/List;

    new-instance v1, Lorg/jcodec/api/transcode/Transcoder$Mapping;

    invoke-direct {v1, p1, p3}, Lorg/jcodec/api/transcode/Transcoder$Mapping;-><init>(IZ)V

    invoke-interface {v0, p2, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
