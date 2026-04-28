.class public final enum Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;
.super Ljava/lang/Enum;
.source "GameRTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/GameRTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AudioProfileType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

.field public static final enum AUDIO_PROFILE_DEFAULT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

.field public static final enum AUDIO_PROFILE_FLUENT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

.field public static final enum AUDIO_PROFILE_HD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

.field public static final enum AUDIO_PROFILE_STANDARD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    const-string v1, "AUDIO_PROFILE_DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_DEFAULT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    new-instance v1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    const-string v3, "AUDIO_PROFILE_FLUENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_FLUENT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    new-instance v3, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    const-string v5, "AUDIO_PROFILE_STANDARD"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_STANDARD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    new-instance v5, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    const-string v7, "AUDIO_PROFILE_HD"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_HD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->$VALUES:[Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value:I

    return-void
.end method

.method public static fromInt(I)Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_FLUENT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    iget v1, v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value:I

    if-ne p0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_STANDARD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    iget v1, v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value:I

    if-ne p0, v1, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_HD:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    iget v1, v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value:I

    if-ne p0, v1, :cond_2

    return-object v0

    :cond_2
    sget-object p0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->AUDIO_PROFILE_DEFAULT:Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->$VALUES:[Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value:I

    return v0
.end method
