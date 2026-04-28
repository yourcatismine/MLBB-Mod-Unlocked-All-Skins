.class public final enum Lorg/jcodec/codecs/aac/Profile;
.super Ljava/lang/Enum;
.source "Profile.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/codecs/aac/Profile;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/codecs/aac/Profile;

.field public static final enum LC:Lorg/jcodec/codecs/aac/Profile;

.field public static final enum MAIN:Lorg/jcodec/codecs/aac/Profile;

.field public static final enum OTHER:Lorg/jcodec/codecs/aac/Profile;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lorg/jcodec/codecs/aac/Profile;

    const-string v1, "MAIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/aac/Profile;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/codecs/aac/Profile;->MAIN:Lorg/jcodec/codecs/aac/Profile;

    new-instance v1, Lorg/jcodec/codecs/aac/Profile;

    const-string v3, "LC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/codecs/aac/Profile;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/codecs/aac/Profile;->LC:Lorg/jcodec/codecs/aac/Profile;

    new-instance v3, Lorg/jcodec/codecs/aac/Profile;

    const-string v5, "OTHER"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/codecs/aac/Profile;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/codecs/aac/Profile;->OTHER:Lorg/jcodec/codecs/aac/Profile;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/jcodec/codecs/aac/Profile;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lorg/jcodec/codecs/aac/Profile;->$VALUES:[Lorg/jcodec/codecs/aac/Profile;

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

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/aac/Profile;
    .locals 1

    const-class v0, Lorg/jcodec/codecs/aac/Profile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/codecs/aac/Profile;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/aac/Profile;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/aac/Profile;->$VALUES:[Lorg/jcodec/codecs/aac/Profile;

    invoke-virtual {v0}, [Lorg/jcodec/codecs/aac/Profile;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/aac/Profile;

    return-object v0
.end method
