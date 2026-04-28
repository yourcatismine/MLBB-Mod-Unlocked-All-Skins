.class public final enum Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;
.super Ljava/lang/Enum;
.source "RawDataBlockType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_CCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_CPE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_DSE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_END:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_FIL:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_LFE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_PCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

.field public static final enum TYPE_SCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v1, "TYPE_SCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_SCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v1, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v3, "TYPE_CPE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_CPE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v3, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v5, "TYPE_CCE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_CCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v5, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v7, "TYPE_LFE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_LFE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v7, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v9, "TYPE_DSE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_DSE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v9, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v11, "TYPE_PCE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_PCE:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v11, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v13, "TYPE_FIL"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_FIL:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    new-instance v13, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const-string v15, "TYPE_END"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->TYPE_END:Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    const/16 v15, 0x8

    new-array v15, v15, [Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    sput-object v15, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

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

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;
    .locals 1

    const-class v0, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    invoke-virtual {v0}, [Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/aac/blocks/RawDataBlockType;

    return-object v0
.end method
