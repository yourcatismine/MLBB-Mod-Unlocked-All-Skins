.class public Lcom/bytedance/bae/ByteAudioModeStrategyTable;
.super Ljava/lang/Object;
.source "ByteAudioModeStrategyTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;,
        Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;
    }
.end annotation


# instance fields
.field public final btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

.field public final buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

.field public final wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    sget-object v1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Communication:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    sget-object v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    sget-object v1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    sget-object v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    sget-object v1, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    sget-object v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->Media:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iput-object p3, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-direct {v0, v1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-direct {v0, v1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    new-instance v0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object p1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;-><init>(Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;)V

    iput-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v1, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v1, v2}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object p1, p1, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_4
    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v0}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    invoke-virtual {v1}, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method
