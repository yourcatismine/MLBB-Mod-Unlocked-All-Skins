.class final enum Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;
.super Ljava/lang/Enum;
.source "BlockCCE.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/aac/blocks/BlockCCE;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "CouplingPoint"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

.field public static final enum AFTER_IMDCT:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

.field public static final enum BEFORE_TNS:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

.field public static final enum BETWEEN_TNS_AND_IMDCT:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

.field public static final enum UNDEF:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    const-string v1, "BEFORE_TNS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->BEFORE_TNS:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    new-instance v1, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    const-string v3, "BETWEEN_TNS_AND_IMDCT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->BETWEEN_TNS_AND_IMDCT:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    new-instance v3, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    const-string v5, "UNDEF"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->UNDEF:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    new-instance v5, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    const-string v7, "AFTER_IMDCT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->AFTER_IMDCT:Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;
    .locals 1

    const-class v0, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    invoke-virtual {v0}, [Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/aac/blocks/BlockCCE$CouplingPoint;

    return-object v0
.end method
