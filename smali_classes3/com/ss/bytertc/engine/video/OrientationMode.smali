.class public final enum Lcom/ss/bytertc/engine/video/OrientationMode;
.super Ljava/lang/Enum;
.source "OrientationMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/video/OrientationMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/video/OrientationMode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/ss/bytertc/engine/video/OrientationMode;

    sput-object v0, Lcom/ss/bytertc/engine/video/OrientationMode;->$VALUES:[Lcom/ss/bytertc/engine/video/OrientationMode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/video/OrientationMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/video/OrientationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/video/OrientationMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/video/OrientationMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/video/OrientationMode;->$VALUES:[Lcom/ss/bytertc/engine/video/OrientationMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/video/OrientationMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/video/OrientationMode;

    return-object v0
.end method
