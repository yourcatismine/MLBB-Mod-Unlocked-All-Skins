.class public final enum Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;
.super Ljava/lang/Enum;
.source "ByteAudioModeStrategyTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/ByteAudioModeStrategyTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

.field public static final enum Communication:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

.field public static final enum Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const-string v1, "Media"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    new-instance v1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const-string v3, "Communication"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Communication:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->$VALUES:[Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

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

    iput p3, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;
    .locals 1

    const-class v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->$VALUES:[Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-virtual {v0}, [Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-object v0
.end method
