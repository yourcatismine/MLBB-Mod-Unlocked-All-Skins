.class final enum Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;
.super Ljava/lang/Enum;
.source "BlockICS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/aac/blocks/BlockICS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "WindowSequence"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

.field public static final enum EIGHT_SHORT_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

.field public static final enum LONG_START_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

.field public static final enum LONG_STOP_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

.field public static final enum ONLY_LONG_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    const-string v1, "ONLY_LONG_SEQUENCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->ONLY_LONG_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    new-instance v1, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    const-string v3, "LONG_START_SEQUENCE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->LONG_START_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    new-instance v3, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    const-string v5, "EIGHT_SHORT_SEQUENCE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    new-instance v5, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    const-string v7, "LONG_STOP_SEQUENCE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->LONG_STOP_SEQUENCE:Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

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

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;
    .locals 1

    const-class v0, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->$VALUES:[Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    invoke-virtual {v0}, [Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/aac/blocks/BlockICS$WindowSequence;

    return-object v0
.end method
