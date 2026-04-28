.class public final enum Lcom/ss/bytertc/engine/RTCEngine$Env;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Env"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$Env;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$Env;

.field public static final enum ENV_BOE:Lcom/ss/bytertc/engine/RTCEngine$Env;

.field public static final enum ENV_PRODUCT:Lcom/ss/bytertc/engine/RTCEngine$Env;

.field public static final enum ENV_TEST:Lcom/ss/bytertc/engine/RTCEngine$Env;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$Env;

    const-string v1, "ENV_PRODUCT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ss/bytertc/engine/RTCEngine$Env;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_PRODUCT:Lcom/ss/bytertc/engine/RTCEngine$Env;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$Env;

    const-string v3, "ENV_BOE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/ss/bytertc/engine/RTCEngine$Env;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_BOE:Lcom/ss/bytertc/engine/RTCEngine$Env;

    new-instance v3, Lcom/ss/bytertc/engine/RTCEngine$Env;

    const-string v5, "ENV_TEST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/ss/bytertc/engine/RTCEngine$Env;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$Env;->ENV_TEST:Lcom/ss/bytertc/engine/RTCEngine$Env;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/RTCEngine$Env;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/RTCEngine$Env;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$Env;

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$Env;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$Env;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$Env;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$Env;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$Env;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$Env;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$Env;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$Env;

    return-object v0
.end method
