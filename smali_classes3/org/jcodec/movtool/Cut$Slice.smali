.class public Lorg/jcodec/movtool/Cut$Slice;
.super Ljava/lang/Object;
.source "Cut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/movtool/Cut;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Slice"
.end annotation


# instance fields
.field private inSec:D

.field private outSec:D


# direct methods
.method public constructor <init>(DD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lorg/jcodec/movtool/Cut$Slice;->inSec:D

    iput-wide p3, p0, Lorg/jcodec/movtool/Cut$Slice;->outSec:D

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/movtool/Cut$Slice;)D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/movtool/Cut$Slice;->inSec:D

    return-wide v0
.end method

.method static synthetic access$100(Lorg/jcodec/movtool/Cut$Slice;)D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/movtool/Cut$Slice;->outSec:D

    return-wide v0
.end method
