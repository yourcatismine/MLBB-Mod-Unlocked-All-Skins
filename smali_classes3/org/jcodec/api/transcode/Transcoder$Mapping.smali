.class Lorg/jcodec/api/transcode/Transcoder$Mapping;
.super Ljava/lang/Object;
.source "Transcoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/Transcoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Mapping"
.end annotation


# instance fields
.field private copy:Z

.field private source:I


# direct methods
.method public constructor <init>(IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/api/transcode/Transcoder$Mapping;->source:I

    iput-boolean p2, p0, Lorg/jcodec/api/transcode/Transcoder$Mapping;->copy:Z

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/api/transcode/Transcoder$Mapping;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/jcodec/api/transcode/Transcoder$Mapping;->copy:Z

    return p0
.end method

.method static synthetic access$100(Lorg/jcodec/api/transcode/Transcoder$Mapping;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/api/transcode/Transcoder$Mapping;->source:I

    return p0
.end method
