.class public final enum Lcom/ss/bytertc/engine/data/VideoPictureType;
.super Ljava/lang/Enum;
.source "VideoPictureType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/VideoPictureType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/VideoPictureType;

.field public static final enum VIDEO_PICTURE_TYPE_B:Lcom/ss/bytertc/engine/data/VideoPictureType;

.field public static final enum VIDEO_PICTURE_TYPE_I:Lcom/ss/bytertc/engine/data/VideoPictureType;

.field public static final enum VIDEO_PICTURE_TYPE_P:Lcom/ss/bytertc/engine/data/VideoPictureType;

.field public static final enum VIDEO_PICTURE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/data/VideoPictureType;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/data/VideoPictureType;

    const-string v1, "VIDEO_PICTURE_TYPE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/VideoPictureType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/VideoPictureType;->VIDEO_PICTURE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/data/VideoPictureType;

    new-instance v1, Lcom/ss/bytertc/engine/data/VideoPictureType;

    const-string v3, "VIDEO_PICTURE_TYPE_I"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/VideoPictureType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/VideoPictureType;->VIDEO_PICTURE_TYPE_I:Lcom/ss/bytertc/engine/data/VideoPictureType;

    new-instance v3, Lcom/ss/bytertc/engine/data/VideoPictureType;

    const-string v5, "VIDEO_PICTURE_TYPE_P"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/VideoPictureType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/VideoPictureType;->VIDEO_PICTURE_TYPE_P:Lcom/ss/bytertc/engine/data/VideoPictureType;

    new-instance v5, Lcom/ss/bytertc/engine/data/VideoPictureType;

    const-string v7, "VIDEO_PICTURE_TYPE_B"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/VideoPictureType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/VideoPictureType;->VIDEO_PICTURE_TYPE_B:Lcom/ss/bytertc/engine/data/VideoPictureType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/data/VideoPictureType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/data/VideoPictureType;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoPictureType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/VideoPictureType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/VideoPictureType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/VideoPictureType;->values()[Lcom/ss/bytertc/engine/data/VideoPictureType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/VideoPictureType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/VideoPictureType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/VideoPictureType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/VideoPictureType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/VideoPictureType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPictureType;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoPictureType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/VideoPictureType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/VideoPictureType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/VideoPictureType;->value:I

    return v0
.end method
