.class public final enum Lcom/ss/bytertc/engine/data/MirrorType;
.super Ljava/lang/Enum;
.source "MirrorType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/MirrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/MirrorType;

.field public static final enum MIRROR_TYPE_NONE:Lcom/ss/bytertc/engine/data/MirrorType;

.field public static final enum MIRROR_TYPE_RENDER:Lcom/ss/bytertc/engine/data/MirrorType;

.field public static final enum MIRROR_TYPE_RENDER_AND_ENCODER:Lcom/ss/bytertc/engine/data/MirrorType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/ss/bytertc/engine/data/MirrorType;

    const-string v1, "MIRROR_TYPE_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/MirrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_NONE:Lcom/ss/bytertc/engine/data/MirrorType;

    new-instance v1, Lcom/ss/bytertc/engine/data/MirrorType;

    const-string v3, "MIRROR_TYPE_RENDER"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/MirrorType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_RENDER:Lcom/ss/bytertc/engine/data/MirrorType;

    new-instance v3, Lcom/ss/bytertc/engine/data/MirrorType;

    const-string v5, "MIRROR_TYPE_RENDER_AND_ENCODER"

    const/4 v6, 0x2

    const/4 v7, 0x3

    invoke-direct {v3, v5, v6, v7}, Lcom/ss/bytertc/engine/data/MirrorType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_RENDER_AND_ENCODER:Lcom/ss/bytertc/engine/data/MirrorType;

    new-array v5, v7, [Lcom/ss/bytertc/engine/data/MirrorType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/data/MirrorType;->$VALUES:[Lcom/ss/bytertc/engine/data/MirrorType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/MirrorType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/MirrorType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/MirrorType;->values()[Lcom/ss/bytertc/engine/data/MirrorType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/MirrorType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/MirrorType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/MirrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/MirrorType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/MirrorType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorType;->$VALUES:[Lcom/ss/bytertc/engine/data/MirrorType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/MirrorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/MirrorType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_NONE:Lcom/ss/bytertc/engine/data/MirrorType;

    if-ne p0, v0, :cond_0

    const-string v0, "kMirrorTypeNone"

    return-object v0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_RENDER:Lcom/ss/bytertc/engine/data/MirrorType;

    if-ne p0, v0, :cond_1

    const-string v0, "kMirrorTypeRender"

    return-object v0

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorType;->MIRROR_TYPE_RENDER_AND_ENCODER:Lcom/ss/bytertc/engine/data/MirrorType;

    if-ne p0, v0, :cond_2

    const-string v0, "kMirrorTypeRenderAndEncoder"

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/MirrorType;->value:I

    return v0
.end method
