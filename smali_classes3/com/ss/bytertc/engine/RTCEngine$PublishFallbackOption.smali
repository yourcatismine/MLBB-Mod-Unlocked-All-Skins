.class public final enum Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PublishFallbackOption"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

.field public static final enum kPublishFallbackDisable:Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

.field public static final enum kPublishFallbackSimulcastSmallVideoOnly:Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    const-string v1, "kPublishFallbackDisable"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->kPublishFallbackDisable:Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    const-string v3, "kPublishFallbackSimulcastSmallVideoOnly"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->kPublishFallbackSimulcastSmallVideoOnly:Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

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

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->value:I

    return v0
.end method
