.class public final enum Lcom/ss/bytertc/engine/data/ScreenMediaType;
.super Ljava/lang/Enum;
.source "ScreenMediaType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/ScreenMediaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/ScreenMediaType;

.field public static final enum SCREEN_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/data/ScreenMediaType;

.field public static final enum SCREEN_MEDIA_TYPE_VIDEO_AND_AUDIO:Lcom/ss/bytertc/engine/data/ScreenMediaType;

.field public static final enum SCREEN_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/data/ScreenMediaType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/data/ScreenMediaType;

    const-string v1, "SCREEN_MEDIA_TYPE_VIDEO_ONLY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/ScreenMediaType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/ScreenMediaType;->SCREEN_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/data/ScreenMediaType;

    new-instance v1, Lcom/ss/bytertc/engine/data/ScreenMediaType;

    const-string v3, "SCREEN_MEDIA_TYPE_AUDIO_ONLY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/ScreenMediaType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/ScreenMediaType;->SCREEN_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/data/ScreenMediaType;

    new-instance v3, Lcom/ss/bytertc/engine/data/ScreenMediaType;

    const-string v5, "SCREEN_MEDIA_TYPE_VIDEO_AND_AUDIO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/ScreenMediaType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/ScreenMediaType;->SCREEN_MEDIA_TYPE_VIDEO_AND_AUDIO:Lcom/ss/bytertc/engine/data/ScreenMediaType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/data/ScreenMediaType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/data/ScreenMediaType;->$VALUES:[Lcom/ss/bytertc/engine/data/ScreenMediaType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/ScreenMediaType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/ScreenMediaType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/ScreenMediaType;->values()[Lcom/ss/bytertc/engine/data/ScreenMediaType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/ScreenMediaType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/ScreenMediaType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/ScreenMediaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/ScreenMediaType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/ScreenMediaType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/ScreenMediaType;->$VALUES:[Lcom/ss/bytertc/engine/data/ScreenMediaType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/ScreenMediaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/ScreenMediaType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/ScreenMediaType;->value:I

    return v0
.end method
