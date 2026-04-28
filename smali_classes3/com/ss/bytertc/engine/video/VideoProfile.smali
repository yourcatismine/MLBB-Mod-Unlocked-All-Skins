.class public Lcom/ss/bytertc/engine/video/VideoProfile;
.super Ljava/lang/Object;
.source "VideoProfile.java"


# static fields
.field private static sVideoProfileMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/ss/bytertc/engine/video/VideoPreset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v2, 0x41

    const/16 v3, 0xa0

    const/16 v4, 0x78

    const/16 v5, 0xf

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v2, 0x32

    invoke-direct {v1, v4, v4, v5, v2}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x140

    const/16 v6, 0xb4

    const/16 v7, 0x8c

    invoke-direct {v1, v3, v6, v5, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v8, 0xa

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v8, 0x64

    invoke-direct {v1, v6, v6, v5, v8}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v8, 0xc

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v8, 0xf0

    invoke-direct {v1, v8, v6, v5, v4}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v4, 0xd

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v8, v6, v5, v8}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v4, 0xe

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v4, 0xc8

    invoke-direct {v1, v3, v8, v5, v4}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v4, 0x14

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v4, 0x168

    invoke-direct {v1, v3, v8, v5, v4}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v6, 0x15

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v8, v8, v5, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v6, 0x16

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v6, 0x1a8

    const/16 v7, 0xdc

    invoke-direct {v1, v6, v8, v5, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v6, 0x17

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v6, 0x280

    const/16 v7, 0x258

    invoke-direct {v1, v6, v4, v5, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v8, 0x1e

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v9, 0x104

    invoke-direct {v1, v4, v4, v5, v9}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v9, 0x20

    invoke-virtual {v0, v9, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v6, v4, v8, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v9, 0x21

    invoke-virtual {v0, v9, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v9, 0x320

    invoke-direct {v1, v6, v4, v5, v9}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v10, 0x22

    invoke-virtual {v0, v10, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v10, 0x190

    invoke-direct {v1, v4, v4, v8, v10}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v11, 0x23

    invoke-virtual {v0, v11, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v11, 0x1e0

    invoke-direct {v1, v11, v4, v5, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x24

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x1ea

    invoke-direct {v1, v11, v4, v8, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x25

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x1f4

    invoke-direct {v1, v6, v11, v5, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x28

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v11, v11, v5, v10}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x2a

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x2ee

    invoke-direct {v1, v6, v11, v8, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x2b

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v11, v11, v8, v7}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x2d

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x4b0

    const/16 v4, 0x350

    invoke-direct {v1, v4, v11, v5, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x2e

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v1, v4, v11, v8, v9}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x2f

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x3a2

    invoke-direct {v1, v4, v11, v8, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v3, 0x30

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v3, 0x46a

    const/16 v4, 0x500

    const/16 v6, 0x2d0

    invoke-direct {v1, v4, v6, v5, v3}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v2, 0x6ae

    invoke-direct {v1, v4, v6, v8, v2}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v2, 0x34

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v2, 0x38e

    const/16 v3, 0x3c0

    invoke-direct {v1, v3, v6, v5, v2}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v2, 0x36

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoPreset;

    const/16 v2, 0x564

    invoke-direct {v1, v3, v6, v8, v2}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    const/16 v2, 0x37

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addVideoVideoPreset(ILcom/ss/bytertc/engine/video/VideoPreset;)V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public static getVideoVideoPreset()Lcom/ss/bytertc/engine/video/VideoPreset;
    .locals 9

    invoke-static {}, Lcom/ss/bytertc/engine/data/RTCData;->instance()Lcom/ss/bytertc/engine/data/RTCData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RTCData;->getVideoStreamDescriptions()[Lcom/ss/bytertc/engine/VideoStreamDescription;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v7, v0, v2

    iget-object v8, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v8, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-le v8, v3, :cond_0

    iget-object v3, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_0
    iget-object v8, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v8, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-le v8, v4, :cond_1

    iget-object v4, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :cond_1
    iget v8, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    if-le v8, v5, :cond_2

    iget v5, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    :cond_2
    iget v8, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    if-le v8, v6, :cond_3

    iget v6, v7, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/ss/bytertc/engine/video/VideoPreset;

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/ss/bytertc/engine/video/VideoPreset;-><init>(IIII)V

    return-object v0
.end method

.method public static getVideoVideoPresetById(I)Lcom/ss/bytertc/engine/video/VideoPreset;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/video/VideoPreset;

    if-nez p0, :cond_0

    sget-object p0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    const/16 v0, 0x21

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/video/VideoPreset;

    :cond_0
    return-object p0
.end method

.method public static getsVideoProfileMap()Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/ss/bytertc/engine/video/VideoPreset;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoProfile;->sVideoProfileMap:Landroid/util/SparseArray;

    return-object v0
.end method
