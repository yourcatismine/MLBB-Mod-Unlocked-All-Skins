.class public final enum Lcom/ss/bytertc/engine/data/VideoSourceType;
.super Ljava/lang/Enum;
.source "VideoSourceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/VideoSourceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/VideoSourceType;

.field public static final enum VIDEO_SOURCE_TYPE_ENCODED_WITHOUT_SIMULCAST:Lcom/ss/bytertc/engine/data/VideoSourceType;

.field public static final enum VIDEO_SOURCE_TYPE_ENCODED_WITH_SIMULCAST:Lcom/ss/bytertc/engine/data/VideoSourceType;

.field public static final enum VIDEO_SOURCE_TYPE_EXTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;

.field public static final enum VIDEO_SOURCE_TYPE_INTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/data/VideoSourceType;

    const-string v1, "VIDEO_SOURCE_TYPE_EXTERNAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/VideoSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_EXTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;

    new-instance v1, Lcom/ss/bytertc/engine/data/VideoSourceType;

    const-string v3, "VIDEO_SOURCE_TYPE_INTERNAL"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/VideoSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_INTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;

    new-instance v3, Lcom/ss/bytertc/engine/data/VideoSourceType;

    const-string v5, "VIDEO_SOURCE_TYPE_ENCODED_WITH_SIMULCAST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/VideoSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_ENCODED_WITH_SIMULCAST:Lcom/ss/bytertc/engine/data/VideoSourceType;

    new-instance v5, Lcom/ss/bytertc/engine/data/VideoSourceType;

    const-string v7, "VIDEO_SOURCE_TYPE_ENCODED_WITHOUT_SIMULCAST"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/VideoSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_ENCODED_WITHOUT_SIMULCAST:Lcom/ss/bytertc/engine/data/VideoSourceType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/data/VideoSourceType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/data/VideoSourceType;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoSourceType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/VideoSourceType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/VideoSourceType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/VideoSourceType;->values()[Lcom/ss/bytertc/engine/data/VideoSourceType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/VideoSourceType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/VideoSourceType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/VideoSourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/VideoSourceType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/VideoSourceType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoSourceType;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoSourceType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/VideoSourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/VideoSourceType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/VideoSourceType;->value:I

    return v0
.end method
