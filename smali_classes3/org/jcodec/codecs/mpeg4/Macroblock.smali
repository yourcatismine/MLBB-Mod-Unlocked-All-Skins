.class public Lorg/jcodec/codecs/mpeg4/Macroblock;
.super Ljava/lang/Object;
.source "Macroblock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;
    }
.end annotation


# static fields
.field public static final MBPRED_SIZE:I = 0xf


# instance fields
.field public acpredDirections:[I

.field public acpredFlag:Z

.field public amv:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public block:[[S

.field public bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public bound:I

.field public bqmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public cbp:I

.field public coded:Z

.field public fieldDCT:Z

.field public fieldForBottom:Z

.field public fieldForTop:Z

.field public fieldPred:Z

.field public mcsel:Z

.field public mode:I

.field public mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field private pmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public pred:[[B

.field public predValues:[[S

.field public predictors:[S

.field private qmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

.field public quant:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[S

    iput-object v1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v1, 0x6

    new-array v2, v1, [I

    iput-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    new-instance v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v2}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    iput-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->amv:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/16 v2, 0x8

    new-array v2, v2, [S

    iput-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predictors:[S

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[S

    iput-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    const/4 v2, 0x4

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iput-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iput-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iput-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->qmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iput-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iput-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->bqmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v6}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v6, v5, v4

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v6}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v6, v5, v4

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->qmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v6}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v6, v5, v4

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v6}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v6, v5, v4

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->bqmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v6}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    new-array v1, v1, [[B

    const/16 v4, 0x100

    new-array v5, v4, [B

    aput-object v5, v1, v3

    const/16 v3, 0x40

    new-array v5, v3, [B

    const/4 v6, 0x1

    aput-object v5, v1, v6

    new-array v5, v3, [B

    aput-object v5, v1, v0

    const/4 v0, 0x3

    new-array v4, v4, [B

    aput-object v4, v1, v0

    new-array v0, v3, [B

    aput-object v0, v1, v2

    const/4 v0, 0x5

    new-array v2, v3, [B

    aput-object v2, v1, v0

    iput-object v1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    return-void

    nop

    :array_0
    .array-data 4
        0x6
        0xf
    .end array-data

    :array_1
    .array-data 4
        0x6
        0x40
    .end array-data
.end method


# virtual methods
.method public reset(III)V
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iput p2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    iput p3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    return-void
.end method
