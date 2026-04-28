.class Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;
.super Ljava/lang/Object;
.source "BaseIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Frame"
.end annotation


# instance fields
.field offset:J

.field pts:I

.field size:I

.field tempRef:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/containers/mps/index/BaseIndexer$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;-><init>()V

    return-void
.end method
