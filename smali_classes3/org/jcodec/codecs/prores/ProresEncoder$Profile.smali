.class public final Lorg/jcodec/codecs/prores/ProresEncoder$Profile;
.super Ljava/lang/Object;
.source "ProresEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/prores/ProresEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Profile"
.end annotation


# static fields
.field public static final HQ:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

.field public static final LT:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

.field public static final PROXY:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

.field public static final STANDARD:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

.field private static final _values:[Lorg/jcodec/codecs/prores/ProresEncoder$Profile;


# instance fields
.field final bitrate:I

.field final firstQp:I

.field public final fourcc:Ljava/lang/String;

.field final lastQp:I

.field final name:Ljava/lang/String;

.field final qmatChroma:[I

.field final qmatLuma:[I


# direct methods
.method static constructor <clinit>()V
    .locals 25

    new-instance v8, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const-string v1, "PROXY"

    sget-object v2, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_LUMA_APCO:[I

    sget-object v3, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_CHROMA_APCO:[I

    const-string v4, "apco"

    const/16 v5, 0x3e8

    const/4 v6, 0x4

    const/16 v7, 0x8

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;-><init>(Ljava/lang/String;[I[ILjava/lang/String;III)V

    sput-object v8, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->PROXY:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    new-instance v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const-string v10, "LT"

    sget-object v11, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_LUMA_APCS:[I

    sget-object v12, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_CHROMA_APCS:[I

    const-string v13, "apcs"

    const/16 v14, 0x834

    const/4 v15, 0x1

    const/16 v16, 0x9

    move-object v9, v0

    invoke-direct/range {v9 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;-><init>(Ljava/lang/String;[I[ILjava/lang/String;III)V

    sput-object v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->LT:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    new-instance v1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const-string v18, "STANDARD"

    sget-object v19, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_LUMA_APCN:[I

    sget-object v20, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_CHROMA_APCN:[I

    const-string v21, "apcn"

    const/16 v22, 0xdac

    const/16 v23, 0x1

    const/16 v24, 0x6

    move-object/from16 v17, v1

    invoke-direct/range {v17 .. v24}, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;-><init>(Ljava/lang/String;[I[ILjava/lang/String;III)V

    sput-object v1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->STANDARD:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    new-instance v2, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const-string v10, "HQ"

    sget-object v11, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_LUMA_APCH:[I

    sget-object v12, Lorg/jcodec/codecs/prores/ProresConsts;->QMAT_CHROMA_APCH:[I

    const-string v13, "apch"

    const/16 v14, 0x1518

    const/16 v16, 0x6

    move-object v9, v2

    invoke-direct/range {v9 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;-><init>(Ljava/lang/String;[I[ILjava/lang/String;III)V

    sput-object v2, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->HQ:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const/4 v3, 0x4

    new-array v3, v3, [Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    const/4 v4, 0x0

    aput-object v8, v3, v4

    const/4 v4, 0x1

    aput-object v0, v3, v4

    const/4 v0, 0x2

    aput-object v1, v3, v0

    const/4 v0, 0x3

    aput-object v2, v3, v0

    sput-object v3, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->_values:[Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;[I[ILjava/lang/String;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->name:Ljava/lang/String;

    iput-object p2, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatLuma:[I

    iput-object p3, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatChroma:[I

    iput-object p4, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->fourcc:Ljava/lang/String;

    iput p5, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->bitrate:I

    iput p6, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->firstQp:I

    iput p7, p0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->lastQp:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/prores/ProresEncoder$Profile;
    .locals 6

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->_values:[Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/prores/ProresEncoder$Profile;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->_values:[Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    return-object v0
.end method
