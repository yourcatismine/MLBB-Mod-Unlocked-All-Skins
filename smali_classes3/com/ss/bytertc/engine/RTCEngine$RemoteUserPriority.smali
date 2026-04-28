.class public final enum Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RemoteUserPriority"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

.field public static final enum REMOTE_USER_PRIORITY_HIGH:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

.field public static final enum REMOTE_USER_PRIORITY_LOW:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

.field public static final enum REMOTE_USER_PRIORITY_MEDIUM:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    const-string v1, "REMOTE_USER_PRIORITY_LOW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->REMOTE_USER_PRIORITY_LOW:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    const/16 v3, 0x64

    const-string v4, "REMOTE_USER_PRIORITY_MEDIUM"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->REMOTE_USER_PRIORITY_MEDIUM:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    new-instance v3, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    const/16 v4, 0xc8

    const-string v6, "REMOTE_USER_PRIORITY_HIGH"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->REMOTE_USER_PRIORITY_HIGH:Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    aput-object v0, v4, v2

    aput-object v1, v4, v5

    aput-object v3, v4, v7

    sput-object v4, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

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

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->value:I

    return v0
.end method
