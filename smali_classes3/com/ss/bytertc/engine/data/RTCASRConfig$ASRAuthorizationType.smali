.class public final enum Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;
.super Ljava/lang/Enum;
.source "RTCASRConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/data/RTCASRConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ASRAuthorizationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

.field public static final enum ASR_AUTHORIZATION_TYPE_SIGNATURE:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

.field public static final enum ASR_AUTHORIZATION_TYPE_TOKEN:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    const-string v1, "ASR_AUTHORIZATION_TYPE_TOKEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->ASR_AUTHORIZATION_TYPE_TOKEN:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    new-instance v1, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    const-string v3, "ASR_AUTHORIZATION_TYPE_SIGNATURE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->ASR_AUTHORIZATION_TYPE_SIGNATURE:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->$VALUES:[Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->$VALUES:[Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->value:I

    return v0
.end method
