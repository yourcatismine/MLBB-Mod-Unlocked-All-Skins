.class public final enum Lorg/jcodec/containers/flv/FLVTag$Type;
.super Ljava/lang/Enum;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/containers/flv/FLVTag$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/containers/flv/FLVTag$Type;

.field public static final enum AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

.field public static final enum SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

.field public static final enum VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lorg/jcodec/containers/flv/FLVTag$Type;

    const-string v1, "VIDEO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/containers/flv/FLVTag$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    new-instance v1, Lorg/jcodec/containers/flv/FLVTag$Type;

    const-string v3, "AUDIO"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/containers/flv/FLVTag$Type;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    new-instance v3, Lorg/jcodec/containers/flv/FLVTag$Type;

    const-string v5, "SCRIPT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/containers/flv/FLVTag$Type;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/containers/flv/FLVTag$Type;->SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/jcodec/containers/flv/FLVTag$Type;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lorg/jcodec/containers/flv/FLVTag$Type;->$VALUES:[Lorg/jcodec/containers/flv/FLVTag$Type;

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

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/containers/flv/FLVTag$Type;
    .locals 1

    const-class v0, Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/flv/FLVTag$Type;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/containers/flv/FLVTag$Type;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->$VALUES:[Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-virtual {v0}, [Lorg/jcodec/containers/flv/FLVTag$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/flv/FLVTag$Type;

    return-object v0
.end method
