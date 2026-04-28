.class public final enum Lcom/ss/bytertc/engine/data/VideoRotation;
.super Ljava/lang/Enum;
.source "VideoRotation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/VideoRotation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/VideoRotation;

.field public static final enum VIDEO_ROTATION_0:Lcom/ss/bytertc/engine/data/VideoRotation;

.field public static final enum VIDEO_ROTATION_180:Lcom/ss/bytertc/engine/data/VideoRotation;

.field public static final enum VIDEO_ROTATION_270:Lcom/ss/bytertc/engine/data/VideoRotation;

.field public static final enum VIDEO_ROTATION_90:Lcom/ss/bytertc/engine/data/VideoRotation;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/ss/bytertc/engine/data/VideoRotation;

    const-string v1, "VIDEO_ROTATION_0"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/VideoRotation;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/VideoRotation;->VIDEO_ROTATION_0:Lcom/ss/bytertc/engine/data/VideoRotation;

    new-instance v1, Lcom/ss/bytertc/engine/data/VideoRotation;

    const/16 v3, 0x5a

    const-string v4, "VIDEO_ROTATION_90"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/ss/bytertc/engine/data/VideoRotation;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/VideoRotation;->VIDEO_ROTATION_90:Lcom/ss/bytertc/engine/data/VideoRotation;

    new-instance v3, Lcom/ss/bytertc/engine/data/VideoRotation;

    const/16 v4, 0xb4

    const-string v6, "VIDEO_ROTATION_180"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/ss/bytertc/engine/data/VideoRotation;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/VideoRotation;->VIDEO_ROTATION_180:Lcom/ss/bytertc/engine/data/VideoRotation;

    new-instance v4, Lcom/ss/bytertc/engine/data/VideoRotation;

    const/16 v6, 0x10e

    const-string v8, "VIDEO_ROTATION_270"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/data/VideoRotation;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/data/VideoRotation;->VIDEO_ROTATION_270:Lcom/ss/bytertc/engine/data/VideoRotation;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/ss/bytertc/engine/data/VideoRotation;

    aput-object v0, v6, v2

    aput-object v1, v6, v5

    aput-object v3, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/ss/bytertc/engine/data/VideoRotation;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoRotation;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/VideoRotation;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/VideoRotation;->values()[Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/VideoRotation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/VideoRotation;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoRotation;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoRotation;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/VideoRotation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/VideoRotation;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/VideoRotation;->value:I

    return v0
.end method
