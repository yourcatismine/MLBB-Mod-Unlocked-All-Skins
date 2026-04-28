.class public final Lnet/sourceforge/jaad/aac/Profile;
.super Ljava/lang/Object;
.source "Profile.java"


# static fields
.field public static final AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_SBR:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_SCALABLE:Lnet/sourceforge/jaad/aac/Profile;

.field public static final AAC_SSR:Lnet/sourceforge/jaad/aac/Profile;

.field private static final ALL:[Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_AAC_SCALABLE:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_AAC_SSR:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_BSAC:Lnet/sourceforge/jaad/aac/Profile;

.field public static final ER_TWIN_VQ:Lnet/sourceforge/jaad/aac/Profile;

.field public static final TWIN_VQ:Lnet/sourceforge/jaad/aac/Profile;

.field public static final UNKNOWN:Lnet/sourceforge/jaad/aac/Profile;


# instance fields
.field private final descr:Ljava/lang/String;

.field private final num:I

.field private final supported:Z


# direct methods
.method static constructor <clinit>()V
    .locals 18

    new-instance v0, Lnet/sourceforge/jaad/aac/Profile;

    const/4 v1, -0x1

    const-string/jumbo v2, "unknown"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v0, Lnet/sourceforge/jaad/aac/Profile;->UNKNOWN:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v0, Lnet/sourceforge/jaad/aac/Profile;

    const-string v1, "AAC Main Profile"

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v2}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v0, Lnet/sourceforge/jaad/aac/Profile;->AAC_MAIN:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v1, Lnet/sourceforge/jaad/aac/Profile;

    const-string v4, "AAC Low Complexity"

    const/4 v5, 0x2

    invoke-direct {v1, v5, v4, v2}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v1, Lnet/sourceforge/jaad/aac/Profile;->AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v4, Lnet/sourceforge/jaad/aac/Profile;

    const-string v6, "AAC Scalable Sample Rate"

    const/4 v7, 0x3

    invoke-direct {v4, v7, v6, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v4, Lnet/sourceforge/jaad/aac/Profile;->AAC_SSR:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v6, Lnet/sourceforge/jaad/aac/Profile;

    const-string v8, "AAC Long Term Prediction"

    const/4 v9, 0x4

    invoke-direct {v6, v9, v8, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v6, Lnet/sourceforge/jaad/aac/Profile;->AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v8, Lnet/sourceforge/jaad/aac/Profile;

    const-string v10, "AAC SBR"

    const/4 v11, 0x5

    invoke-direct {v8, v11, v10, v2}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v8, Lnet/sourceforge/jaad/aac/Profile;->AAC_SBR:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v10, Lnet/sourceforge/jaad/aac/Profile;

    const-string v12, "Scalable AAC"

    const/4 v13, 0x6

    invoke-direct {v10, v13, v12, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v10, Lnet/sourceforge/jaad/aac/Profile;->AAC_SCALABLE:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v12, Lnet/sourceforge/jaad/aac/Profile;

    const-string v14, "TwinVQ"

    const/4 v15, 0x7

    invoke-direct {v12, v15, v14, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v12, Lnet/sourceforge/jaad/aac/Profile;->TWIN_VQ:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v14, Lnet/sourceforge/jaad/aac/Profile;

    const-string v15, "AAC Low Delay"

    const/16 v13, 0xb

    invoke-direct {v14, v13, v15, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v14, Lnet/sourceforge/jaad/aac/Profile;->AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v15, Lnet/sourceforge/jaad/aac/Profile;

    const-string v13, "Error Resilient AAC Low Complexity"

    const/16 v11, 0x11

    invoke-direct {v15, v11, v13, v2}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v15, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LC:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v13, Lnet/sourceforge/jaad/aac/Profile;

    const-string v11, "Error Resilient AAC SSR"

    const/16 v9, 0x12

    invoke-direct {v13, v9, v11, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v13, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_SSR:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v11, Lnet/sourceforge/jaad/aac/Profile;

    const-string v9, "Error Resilient AAC Long Term Prediction"

    const/16 v7, 0x13

    invoke-direct {v11, v7, v9, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v11, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LTP:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v9, Lnet/sourceforge/jaad/aac/Profile;

    const-string v7, "Error Resilient Scalable AAC"

    const/16 v5, 0x14

    invoke-direct {v9, v5, v7, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v9, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_SCALABLE:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v7, Lnet/sourceforge/jaad/aac/Profile;

    const-string v5, "Error Resilient TwinVQ"

    const/16 v2, 0x15

    invoke-direct {v7, v2, v5, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v7, Lnet/sourceforge/jaad/aac/Profile;->ER_TWIN_VQ:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v5, Lnet/sourceforge/jaad/aac/Profile;

    const-string v2, "Error Resilient BSAC"

    move-object/from16 v16, v7

    const/16 v7, 0x16

    invoke-direct {v5, v7, v2, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v5, Lnet/sourceforge/jaad/aac/Profile;->ER_BSAC:Lnet/sourceforge/jaad/aac/Profile;

    new-instance v2, Lnet/sourceforge/jaad/aac/Profile;

    const-string v7, "Error Resilient AAC Low Delay"

    move-object/from16 v17, v5

    const/16 v5, 0x17

    invoke-direct {v2, v5, v7, v3}, Lnet/sourceforge/jaad/aac/Profile;-><init>(ILjava/lang/String;Z)V

    sput-object v2, Lnet/sourceforge/jaad/aac/Profile;->ER_AAC_LD:Lnet/sourceforge/jaad/aac/Profile;

    new-array v5, v5, [Lnet/sourceforge/jaad/aac/Profile;

    aput-object v0, v5, v3

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v4, v5, v0

    const/4 v0, 0x3

    aput-object v6, v5, v0

    const/4 v0, 0x4

    aput-object v8, v5, v0

    const/4 v0, 0x5

    aput-object v10, v5, v0

    const/4 v0, 0x6

    aput-object v12, v5, v0

    const/4 v0, 0x0

    const/4 v1, 0x7

    aput-object v0, v5, v1

    const/16 v1, 0x8

    aput-object v0, v5, v1

    const/16 v1, 0x9

    aput-object v0, v5, v1

    const/16 v1, 0xa

    aput-object v14, v5, v1

    const/16 v1, 0xb

    aput-object v0, v5, v1

    const/16 v1, 0xc

    aput-object v0, v5, v1

    const/16 v1, 0xd

    aput-object v0, v5, v1

    const/16 v1, 0xe

    aput-object v0, v5, v1

    const/16 v1, 0xf

    aput-object v0, v5, v1

    const/16 v0, 0x10

    aput-object v15, v5, v0

    const/16 v0, 0x11

    aput-object v13, v5, v0

    const/16 v0, 0x12

    aput-object v11, v5, v0

    const/16 v0, 0x13

    aput-object v9, v5, v0

    const/16 v0, 0x14

    aput-object v16, v5, v0

    const/16 v0, 0x15

    aput-object v17, v5, v0

    const/16 v0, 0x16

    aput-object v2, v5, v0

    sput-object v5, Lnet/sourceforge/jaad/aac/Profile;->ALL:[Lnet/sourceforge/jaad/aac/Profile;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/Profile;->num:I

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/Profile;->descr:Ljava/lang/String;

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/Profile;->supported:Z

    return-void
.end method

.method public static forInt(I)Lnet/sourceforge/jaad/aac/Profile;
    .locals 2

    if-lez p0, :cond_1

    sget-object v0, Lnet/sourceforge/jaad/aac/Profile;->ALL:[Lnet/sourceforge/jaad/aac/Profile;

    array-length v1, v0

    if-le p0, v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    goto :goto_1

    :cond_1
    :goto_0
    sget-object p0, Lnet/sourceforge/jaad/aac/Profile;->UNKNOWN:Lnet/sourceforge/jaad/aac/Profile;

    :goto_1
    return-object p0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Profile;->descr:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/Profile;->num:I

    return v0
.end method

.method public isDecodingSupported()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/Profile;->supported:Z

    return v0
.end method

.method public isErrorResilientProfile()Z
    .locals 2

    iget v0, p0, Lnet/sourceforge/jaad/aac/Profile;->num:I

    const/16 v1, 0x10

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/Profile;->descr:Ljava/lang/String;

    return-object v0
.end method
