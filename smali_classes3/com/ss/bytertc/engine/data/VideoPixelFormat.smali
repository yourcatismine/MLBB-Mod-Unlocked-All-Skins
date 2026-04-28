.class public final enum Lcom/ss/bytertc/engine/data/VideoPixelFormat;
.super Ljava/lang/Enum;
.source "VideoPixelFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/VideoPixelFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatNV12:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatNV21:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatRGBA:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public static final enum kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v1, "kVideoPixelFormatUnknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v3, "kVideoPixelFormatI420"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v3, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v5, "kVideoPixelFormatNV12"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatNV12:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v5, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v7, "kVideoPixelFormatNV21"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatNV21:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v7, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v9, "kVideoPixelFormatRGBA"

    const/4 v10, 0x4

    const/4 v11, 0x5

    invoke-direct {v7, v9, v10, v11}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatRGBA:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v9, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const-string v12, "kVideoPixelFormatTexture2D"

    const/16 v13, 0xde1

    invoke-direct {v9, v12, v11, v13}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTexture2D:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    new-instance v12, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const v13, 0x8d65

    const-string v14, "kVideoPixelFormatTextureOES"

    const/4 v15, 0x6

    invoke-direct {v12, v14, v15, v13}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatTextureOES:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    const/4 v13, 0x7

    new-array v13, v13, [Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v11

    aput-object v12, v13, v15

    sput-object v13, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->values()[Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/VideoPixelFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat$1;->$SwitchMap$com$ss$bytertc$engine$data$VideoPixelFormat:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, "kVideoPixelFormatUnknown"

    return-object v0

    :pswitch_0
    const-string v0, "kVideoPixelFormatTextureOES"

    return-object v0

    :pswitch_1
    const-string v0, "kVideoPixelFormatTexture2D"

    return-object v0

    :pswitch_2
    const-string v0, "kVideoPixelFormatRGBA"

    return-object v0

    :pswitch_3
    const-string v0, "kVideoPixelFormatNV21"

    return-object v0

    :pswitch_4
    const-string v0, "kVideoPixelFormatNV12"

    return-object v0

    :pswitch_5
    const-string v0, "kVideoPixelFormatI420"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value:I

    return v0
.end method
