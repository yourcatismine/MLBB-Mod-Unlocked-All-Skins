.class public Lnet/sourceforge/jaad/aac/tools/TNS;
.super Ljava/lang/Object;
.source "TNS.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/tools/TNSTables;


# static fields
.field private static final LONG_BITS:[I

.field private static final SHORT_BITS:[I

.field private static final TNS_MAX_ORDER:I = 0x14


# instance fields
.field private coef:[[[F

.field private direction:[[Z

.field private length:[[I

.field private nFilt:[I

.field private order:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x3

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/tools/TNS;->SHORT_BITS:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/tools/TNS;->LONG_BITS:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x4
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x6
        0x5
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->nFilt:[I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->length:[[I

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->direction:[[Z

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->order:[[I

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->coef:[[[F

    return-void

    :array_0
    .array-data 4
        0x8
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x8
        0x4
    .end array-data

    :array_2
    .array-data 4
        0x8
        0x4
    .end array-data

    :array_3
    .array-data 4
        0x8
        0x4
        0x14
    .end array-data
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowCount()I

    move-result v0

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, Lnet/sourceforge/jaad/aac/tools/TNS;->SHORT_BITS:[I

    goto :goto_0

    :cond_0
    sget-object p2, Lnet/sourceforge/jaad/aac/tools/TNS;->LONG_BITS:[I

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->nFilt:[I

    aget v4, p2, v1

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    aput v4, v3, v2

    if-eqz v4, :cond_3

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v3

    const/4 v4, 0x0

    :goto_2
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->nFilt:[I

    aget v5, v5, v2

    if-ge v4, v5, :cond_3

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->length:[[I

    aget-object v5, v5, v2

    const/4 v6, 0x1

    aget v6, p2, v6

    invoke-interface {p1, v6}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v6

    aput v6, v5, v4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->order:[[I

    aget-object v5, v5, v2

    const/4 v6, 0x2

    aget v7, p2, v6

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    aput v7, v5, v4

    const/16 v5, 0x14

    if-gt v7, v5, :cond_2

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->order:[[I

    aget-object v5, v5, v2

    aget v5, v5, v4

    if-eqz v5, :cond_1

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->direction:[[Z

    aget-object v5, v5, v2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v7

    aput-boolean v7, v5, v4

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v5

    add-int/lit8 v7, v3, 0x3

    sub-int/2addr v7, v5

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v3

    const/4 v6, 0x0

    :goto_3
    iget-object v8, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->order:[[I

    aget-object v8, v8, v2

    aget v8, v8, v4

    if-ge v6, v8, :cond_1

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->coef:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v4

    sget-object v9, Lnet/sourceforge/jaad/aac/tools/TNS;->TNS_TABLES:[[F

    aget-object v9, v9, v5

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v10

    aget v9, v9, v10

    aput v9, v8, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "TNS filter out of range: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/TNS;->order:[[I

    aget-object v0, v0, v2

    aget v0, v0, v4

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_4
    return-void
.end method

.method public process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;Z)V
    .locals 0

    return-void
.end method
