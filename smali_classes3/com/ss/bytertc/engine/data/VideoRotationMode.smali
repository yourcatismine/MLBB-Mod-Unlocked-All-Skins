.class public final enum Lcom/ss/bytertc/engine/data/VideoRotationMode;
.super Ljava/lang/Enum;
.source "VideoRotationMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/VideoRotationMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/VideoRotationMode;

.field public static final enum FollowApp:Lcom/ss/bytertc/engine/data/VideoRotationMode;

.field public static final enum FollowGSensor:Lcom/ss/bytertc/engine/data/VideoRotationMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/data/VideoRotationMode;

    const-string v1, "FollowApp"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/VideoRotationMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/VideoRotationMode;->FollowApp:Lcom/ss/bytertc/engine/data/VideoRotationMode;

    new-instance v1, Lcom/ss/bytertc/engine/data/VideoRotationMode;

    const-string v3, "FollowGSensor"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/VideoRotationMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/VideoRotationMode;->FollowGSensor:Lcom/ss/bytertc/engine/data/VideoRotationMode;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/data/VideoRotationMode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/data/VideoRotationMode;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoRotationMode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/VideoRotationMode;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/VideoRotationMode;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/VideoRotationMode;->values()[Lcom/ss/bytertc/engine/data/VideoRotationMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/VideoRotationMode;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/VideoRotationMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/VideoRotationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/VideoRotationMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/VideoRotationMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoRotationMode;->$VALUES:[Lcom/ss/bytertc/engine/data/VideoRotationMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/VideoRotationMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/VideoRotationMode;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoRotationMode;->FollowGSensor:Lcom/ss/bytertc/engine/data/VideoRotationMode;

    if-ne p0, v0, :cond_0

    const-string v0, "kVideoRotationModeFollowGSensor"

    goto :goto_0

    :cond_0
    const-string v0, "kVideoRotationModeFollowApp"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/VideoRotationMode;->value:I

    return v0
.end method
