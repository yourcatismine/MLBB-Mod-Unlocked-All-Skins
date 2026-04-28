.class public final Lnet/sourceforge/jaad/aac/SampleFrequency;
.super Ljava/lang/Object;
.source "SampleFrequency.java"


# static fields
.field public static final SAMPLE_FREQUENCY_11025:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_12000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_16000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_22050:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_24000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_32000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_44100:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_48000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_64000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_8000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_88200:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_96000:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field public static final SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field private static final _values:[Lnet/sourceforge/jaad/aac/SampleFrequency;


# instance fields
.field private final frequency:I

.field private final index:I

.field private final maxTNS_SFB:[I

.field private final prediction:[I


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lnet/sourceforge/jaad/aac/SampleFrequency;

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    new-array v3, v1, [I

    fill-array-data v3, :array_1

    const/4 v4, 0x0

    const v5, 0x17700

    invoke-direct {v0, v4, v5, v2, v3}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v0, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_96000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v2, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v3, v1, [I

    fill-array-data v3, :array_2

    new-array v5, v1, [I

    fill-array-data v5, :array_3

    const/4 v6, 0x1

    const v7, 0x15888

    invoke-direct {v2, v6, v7, v3, v5}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v2, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_88200:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v3, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v5, v1, [I

    fill-array-data v5, :array_4

    new-array v7, v1, [I

    fill-array-data v7, :array_5

    const v8, 0xfa00

    invoke-direct {v3, v1, v8, v5, v7}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v3, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_64000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v5, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v7, v1, [I

    fill-array-data v7, :array_6

    new-array v8, v1, [I

    fill-array-data v8, :array_7

    const/4 v9, 0x3

    const v10, 0xbb80

    invoke-direct {v5, v9, v10, v7, v8}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v5, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_48000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v7, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v8, v1, [I

    fill-array-data v8, :array_8

    new-array v10, v1, [I

    fill-array-data v10, :array_9

    const/4 v11, 0x4

    const v12, 0xac44

    invoke-direct {v7, v11, v12, v8, v10}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v7, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_44100:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v8, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v10, v1, [I

    fill-array-data v10, :array_a

    new-array v12, v1, [I

    fill-array-data v12, :array_b

    const/4 v13, 0x5

    const/16 v14, 0x7d00

    invoke-direct {v8, v13, v14, v10, v12}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v8, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_32000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v10, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v12, v1, [I

    fill-array-data v12, :array_c

    new-array v14, v1, [I

    fill-array-data v14, :array_d

    const/4 v15, 0x6

    const/16 v13, 0x5dc0

    invoke-direct {v10, v15, v13, v12, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v10, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_24000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v12, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v13, v1, [I

    fill-array-data v13, :array_e

    new-array v14, v1, [I

    fill-array-data v14, :array_f

    const/4 v15, 0x7

    const/16 v11, 0x5622

    invoke-direct {v12, v15, v11, v13, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v12, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_22050:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v11, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v13, v1, [I

    fill-array-data v13, :array_10

    new-array v14, v1, [I

    fill-array-data v14, :array_11

    const/16 v15, 0x8

    const/16 v9, 0x3e80

    invoke-direct {v11, v15, v9, v13, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v11, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_16000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v9, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v13, v1, [I

    fill-array-data v13, :array_12

    new-array v14, v1, [I

    fill-array-data v14, :array_13

    const/16 v15, 0x9

    const/16 v6, 0x2ee0

    invoke-direct {v9, v15, v6, v13, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v9, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_12000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v6, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v13, v1, [I

    fill-array-data v13, :array_14

    new-array v14, v1, [I

    fill-array-data v14, :array_15

    const/16 v15, 0xa

    const/16 v4, 0x2b11

    invoke-direct {v6, v15, v4, v13, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v6, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_11025:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v4, Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-array v13, v1, [I

    fill-array-data v13, :array_16

    new-array v14, v1, [I

    fill-array-data v14, :array_17

    const/16 v15, 0xb

    const/16 v1, 0x1f40

    invoke-direct {v4, v15, v1, v13, v14}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v4, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_8000:Lnet/sourceforge/jaad/aac/SampleFrequency;

    new-instance v1, Lnet/sourceforge/jaad/aac/SampleFrequency;

    const/4 v13, 0x2

    new-array v14, v13, [I

    fill-array-data v14, :array_18

    new-array v15, v13, [I

    fill-array-data v15, :array_19

    const/4 v13, -0x1

    move-object/from16 v16, v4

    const/4 v4, 0x0

    invoke-direct {v1, v13, v4, v14, v15}, Lnet/sourceforge/jaad/aac/SampleFrequency;-><init>(II[I[I)V

    sput-object v1, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    const/16 v13, 0xd

    new-array v13, v13, [Lnet/sourceforge/jaad/aac/SampleFrequency;

    aput-object v0, v13, v4

    const/4 v0, 0x1

    aput-object v2, v13, v0

    const/4 v0, 0x2

    aput-object v3, v13, v0

    const/4 v0, 0x3

    aput-object v5, v13, v0

    const/4 v0, 0x4

    aput-object v7, v13, v0

    const/4 v0, 0x5

    aput-object v8, v13, v0

    const/4 v0, 0x6

    aput-object v10, v13, v0

    const/4 v0, 0x7

    aput-object v12, v13, v0

    const/16 v0, 0x8

    aput-object v11, v13, v0

    const/16 v0, 0x9

    aput-object v9, v13, v0

    const/16 v0, 0xa

    aput-object v6, v13, v0

    const/16 v0, 0xb

    aput-object v16, v13, v0

    const/16 v0, 0xc

    aput-object v1, v13, v0

    sput-object v13, Lnet/sourceforge/jaad/aac/SampleFrequency;->_values:[Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-void

    nop

    :array_0
    .array-data 4
        0x21
        0x200
    .end array-data

    :array_1
    .array-data 4
        0x1f
        0x9
    .end array-data

    :array_2
    .array-data 4
        0x21
        0x200
    .end array-data

    :array_3
    .array-data 4
        0x1f
        0x9
    .end array-data

    :array_4
    .array-data 4
        0x26
        0x298
    .end array-data

    :array_5
    .array-data 4
        0x22
        0xa
    .end array-data

    :array_6
    .array-data 4
        0x28
        0x2a0
    .end array-data

    :array_7
    .array-data 4
        0x28
        0xe
    .end array-data

    :array_8
    .array-data 4
        0x28
        0x2a0
    .end array-data

    :array_9
    .array-data 4
        0x2a
        0xe
    .end array-data

    :array_a
    .array-data 4
        0x28
        0x2a0
    .end array-data

    :array_b
    .array-data 4
        0x33
        0xe
    .end array-data

    :array_c
    .array-data 4
        0x29
        0x28c
    .end array-data

    :array_d
    .array-data 4
        0x2e
        0xe
    .end array-data

    :array_e
    .array-data 4
        0x29
        0x28c
    .end array-data

    :array_f
    .array-data 4
        0x2e
        0xe
    .end array-data

    :array_10
    .array-data 4
        0x25
        0x298
    .end array-data

    :array_11
    .array-data 4
        0x2a
        0xe
    .end array-data

    :array_12
    .array-data 4
        0x25
        0x298
    .end array-data

    :array_13
    .array-data 4
        0x2a
        0xe
    .end array-data

    :array_14
    .array-data 4
        0x25
        0x298
    .end array-data

    :array_15
    .array-data 4
        0x2a
        0xe
    .end array-data

    :array_16
    .array-data 4
        0x22
        0x298
    .end array-data

    :array_17
    .array-data 4
        0x27
        0xe
    .end array-data

    :array_18
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_19
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private constructor <init>(II[I[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->index:I

    iput p2, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->frequency:I

    iput-object p3, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->prediction:[I

    iput-object p4, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->maxTNS_SFB:[I

    return-void
.end method

.method public static forFrequency(I)Lnet/sourceforge/jaad/aac/SampleFrequency;
    .locals 5

    invoke-static {}, Lnet/sourceforge/jaad/aac/SampleFrequency;->values()[Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-nez v1, :cond_1

    const/16 v3, 0xc

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lnet/sourceforge/jaad/aac/SampleFrequency;->frequency:I

    if-ne p0, v4, :cond_0

    move-object v1, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    sget-object v1, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    :cond_2
    return-object v1
.end method

.method public static forInt(I)Lnet/sourceforge/jaad/aac/SampleFrequency;
    .locals 1

    if-ltz p0, :cond_0

    const/16 v0, 0xc

    if-ge p0, v0, :cond_0

    invoke-static {}, Lnet/sourceforge/jaad/aac/SampleFrequency;->values()[Lnet/sourceforge/jaad/aac/SampleFrequency;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    sget-object p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->SAMPLE_FREQUENCY_NONE:Lnet/sourceforge/jaad/aac/SampleFrequency;

    :goto_0
    return-object p0
.end method

.method public static values()[Lnet/sourceforge/jaad/aac/SampleFrequency;
    .locals 1

    sget-object v0, Lnet/sourceforge/jaad/aac/SampleFrequency;->_values:[Lnet/sourceforge/jaad/aac/SampleFrequency;

    return-object v0
.end method


# virtual methods
.method public getFrequency()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->frequency:I

    return v0
.end method

.method public getIndex()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->index:I

    return v0
.end method

.method public getMaximalPredictionSFB()I
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->prediction:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getMaximalTNS_SFB(Z)I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->maxTNS_SFB:[I

    aget p1, v0, p1

    return p1
.end method

.method public getPredictorCount()I
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->prediction:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleFrequency;->frequency:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
