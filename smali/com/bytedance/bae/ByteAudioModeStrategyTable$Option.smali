.class public Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;
.super Ljava/lang/Object;
.source "ByteAudioModeStrategyTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/ByteAudioModeStrategyTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Option"
.end annotation


# instance fields
.field public micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

.field public micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    sget-object v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iget-object p1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    check-cast p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iget-object v3, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iget-object p1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-virtual {v0}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method
