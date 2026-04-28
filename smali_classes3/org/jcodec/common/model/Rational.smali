.class public Lorg/jcodec/common/model/Rational;
.super Ljava/lang/Object;
.source "Rational.java"


# static fields
.field public static final HALF:Lorg/jcodec/common/model/Rational;

.field public static final ONE:Lorg/jcodec/common/model/Rational;

.field public static final ZERO:Lorg/jcodec/common/model/Rational;


# instance fields
.field public final den:I

.field public final num:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Rational;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    sput-object v0, Lorg/jcodec/common/model/Rational;->ONE:Lorg/jcodec/common/model/Rational;

    new-instance v0, Lorg/jcodec/common/model/Rational;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    sput-object v0, Lorg/jcodec/common/model/Rational;->HALF:Lorg/jcodec/common/model/Rational;

    new-instance v0, Lorg/jcodec/common/model/Rational;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    sput-object v0, Lorg/jcodec/common/model/Rational;->ZERO:Lorg/jcodec/common/model/Rational;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/common/model/Rational;->num:I

    iput p2, p0, Lorg/jcodec/common/model/Rational;->den:I

    return-void
.end method

.method public static R(II)Lorg/jcodec/common/model/Rational;
    .locals 1

    new-instance v0, Lorg/jcodec/common/model/Rational;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public static R1(I)Lorg/jcodec/common/model/Rational;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lorg/jcodec/common/model/Rational;
    .locals 3

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :cond_0
    const/4 v1, 0x1

    if-lez v0, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lorg/jcodec/common/model/Rational;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v0, v1, p0}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0

    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0, v1}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object p0

    return-object p0
.end method

.method public static parseRational(Ljava/lang/String;)Lorg/jcodec/common/model/Rational;
    .locals 0

    invoke-static {p0}, Lorg/jcodec/common/model/Rational;->parse(Ljava/lang/String;)Lorg/jcodec/common/model/Rational;

    move-result-object p0

    return-object p0
.end method

.method public static reduce(II)Lorg/jcodec/common/model/Rational;
    .locals 2

    invoke-static {p0, p1}, Lorg/jcodec/common/tools/MathUtil;->gcd(II)I

    move-result v0

    new-instance v1, Lorg/jcodec/common/model/Rational;

    div-int/2addr p0, v0

    div-int/2addr p1, v0

    invoke-direct {v1, p0, p1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v1
.end method

.method public static reduceRational(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v0

    invoke-virtual {p0}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result p0

    invoke-static {v0, p0}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public divide(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 2

    iget v0, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->den:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    mul-int p1, p1, v1

    invoke-static {v0, p1}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    return-object p1
.end method

.method public divideBy(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    mul-int v1, v1, p1

    invoke-static {v0, v1}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    return-object p1
.end method

.method public divideByInt(I)Lorg/jcodec/common/model/Rational;
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v2, v2, p1

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public divideByLarge(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;
    .locals 6

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v0, v0, v2

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v2, v2

    iget-wide v4, p1, Lorg/jcodec/common/model/RationalLarge;->num:J

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->reduceLong(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p1

    return-object p1
.end method

.method public divideByS(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v1, v1, p1

    div-int/2addr v0, v1

    return v0
.end method

.method public divideInt(I)Lorg/jcodec/common/model/Rational;
    .locals 2

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v1, v1, p1

    iget p1, p0, Lorg/jcodec/common/model/Rational;->num:I

    invoke-direct {v0, v1, p1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public divideLarge(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;
    .locals 6

    iget-wide v0, p1, Lorg/jcodec/common/model/RationalLarge;->num:J

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    iget p1, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v4, p1

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->reduceLong(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p1

    return-object p1
.end method

.method public divideLong(J)J
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v0, v0

    mul-long v0, v0, p1

    iget p1, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long p1, p1

    div-long/2addr v0, p1

    return-wide v0
.end method

.method public divideS(I)I
    .locals 4

    iget v0, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v0, v0

    int-to-long v2, p1

    mul-long v0, v0, v2

    iget p1, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    check-cast p1, Lorg/jcodec/common/model/Rational;

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    iget v3, p1, Lorg/jcodec/common/model/Rational;->den:I

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    iget v2, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    if-eq v2, p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public equalsRational(Lorg/jcodec/common/model/Rational;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public flip()Lorg/jcodec/common/model/Rational;
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->num:I

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public getDen()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Rational;->den:I

    return v0
.end method

.method public getNum()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    return v0
.end method

.method public greaterOrEqualTo(Lorg/jcodec/common/model/Rational;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v1

    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public greaterThen(Lorg/jcodec/common/model/Rational;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v1

    if-le v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->den:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    add-int/2addr v0, v1

    return v0
.end method

.method public minus(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 3

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v2

    sub-int/2addr v0, p1

    mul-int v2, v2, v1

    invoke-static {v0, v2}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    return-object p1
.end method

.method public minusInt(I)Lorg/jcodec/common/model/Rational;
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v2

    sub-int/2addr v1, p1

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public minusLarge(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;
    .locals 7

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v0, v0, v2

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->num:J

    iget v4, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v5, v4

    mul-long v2, v2, v5

    sub-long/2addr v0, v2

    int-to-long v2, v4

    iget-wide v4, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->reduceLong(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p1

    return-object p1
.end method

.method public multiply(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->num:I

    mul-int v0, v0, v1

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    iget p1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v1, v1, p1

    invoke-static {v0, v1}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    return-object p1
.end method

.method public multiplyInt(I)Lorg/jcodec/common/model/Rational;
    .locals 2

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    mul-int v1, v1, p1

    iget p1, p0, Lorg/jcodec/common/model/Rational;->den:I

    invoke-direct {v0, v1, p1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public multiplyLarge(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;
    .locals 6

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->num:J

    mul-long v0, v0, v2

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v2, v2

    iget-wide v4, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->reduceLong(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p1

    return-object p1
.end method

.method public multiplyLong(J)J
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    mul-long v0, v0, p1

    iget p1, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long p1, p1

    div-long/2addr v0, p1

    return-wide v0
.end method

.method public multiplyS(I)I
    .locals 4

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    int-to-long v2, p1

    mul-long v0, v0, v2

    iget p1, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method public plus(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/model/Rational;
    .locals 3

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v2

    add-int/2addr v0, p1

    mul-int v2, v2, v1

    invoke-static {v0, v2}, Lorg/jcodec/common/model/Rational;->reduce(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    return-object p1
.end method

.method public plusInt(I)Lorg/jcodec/common/model/Rational;
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Rational;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v2

    add-int/2addr v1, p1

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    return-object v0
.end method

.method public plusLarge(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;
    .locals 7

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-long v0, v0

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v0, v0, v2

    iget-wide v2, p1, Lorg/jcodec/common/model/RationalLarge;->num:J

    iget v4, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-long v5, v4

    mul-long v2, v2, v5

    add-long/2addr v0, v2

    int-to-long v2, v4

    iget-wide v4, p1, Lorg/jcodec/common/model/RationalLarge;->den:J

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/common/model/RationalLarge;->reduceLong(JJ)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p1

    return-object p1
.end method

.method public scalar()F
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-float v0, v0

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public scalarClip()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    div-int/2addr v0, v1

    return v0
.end method

.method public smallerOrEqualTo(Lorg/jcodec/common/model/Rational;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v1

    if-gt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public smallerThen(Lorg/jcodec/common/model/Rational;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p1, Lorg/jcodec/common/model/Rational;->den:I

    mul-int v0, v0, v1

    iget p1, p1, Lorg/jcodec/common/model/Rational;->num:I

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    mul-int p1, p1, v1

    if-ge v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toDouble()D
    .locals 4

    iget v0, p0, Lorg/jcodec/common/model/Rational;->num:I

    int-to-double v0, v0

    iget v2, p0, Lorg/jcodec/common/model/Rational;->den:I

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lorg/jcodec/common/model/Rational;->num:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/jcodec/common/model/Rational;->den:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
