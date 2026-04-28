.class public final enum Lcom/ss/bytertc/engine/data/ColorSpace;
.super Ljava/lang/Enum;
.source "ColorSpace.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/ColorSpace;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/ColorSpace;

.field public static final enum kColorSpaceUnknown:Lcom/ss/bytertc/engine/data/ColorSpace;

.field public static final enum kColorSpaceYCbCrBT601FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

.field public static final enum kColorSpaceYCbCrBT601LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

.field public static final enum kColorSpaceYCbCrBT709FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

.field public static final enum kColorSpaceYCbCrBT709LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/ss/bytertc/engine/data/ColorSpace;

    const-string v1, "kColorSpaceUnknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceUnknown:Lcom/ss/bytertc/engine/data/ColorSpace;

    new-instance v1, Lcom/ss/bytertc/engine/data/ColorSpace;

    const-string v3, "kColorSpaceYCbCrBT601LimitedRange"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    new-instance v3, Lcom/ss/bytertc/engine/data/ColorSpace;

    const-string v5, "kColorSpaceYCbCrBT601FullRange"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    new-instance v5, Lcom/ss/bytertc/engine/data/ColorSpace;

    const-string v7, "kColorSpaceYCbCrBT709LimitedRange"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT709LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    new-instance v7, Lcom/ss/bytertc/engine/data/ColorSpace;

    const-string v9, "kColorSpaceYCbCrBT709FullRange"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/data/ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT709FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/ss/bytertc/engine/data/ColorSpace;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/ss/bytertc/engine/data/ColorSpace;->$VALUES:[Lcom/ss/bytertc/engine/data/ColorSpace;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/ColorSpace;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/ColorSpace;->values()[Lcom/ss/bytertc/engine/data/ColorSpace;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/ColorSpace;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/ColorSpace;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace;->$VALUES:[Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/ColorSpace;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/ColorSpace;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace$1;->$SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/ColorSpace;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const-string v0, "kColorSpaceUnknown"

    return-object v0

    :cond_0
    const-string v0, "kColorSpaceYCbCrBT709FullRange"

    return-object v0

    :cond_1
    const-string v0, "kColorSpaceYCbCrBT709LimitedRange"

    return-object v0

    :cond_2
    const-string v0, "kColorSpaceYCbCrBT601FullRange"

    return-object v0

    :cond_3
    const-string v0, "kColorSpaceYCbCrBT601LimitedRange"

    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/ColorSpace;->value:I

    return v0
.end method
