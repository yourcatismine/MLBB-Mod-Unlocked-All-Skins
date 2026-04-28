.class public Lcom/ss/bytertc/engine/NativePositionAudioRender;
.super Ljava/lang/Object;
.source "NativePositionAudioRender.java"

# interfaces
.implements Lcom/ss/bytertc/engine/audio/IPositionAudioRender;


# instance fields
.field private mLock:Ljava/lang/Object;

.field private mNaiveInstance:J


# direct methods
.method public constructor <init>(J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mLock:Ljava/lang/Object;

    iput-wide p1, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    return-void
.end method

.method private native nativeEnableAudioSpatialRender(JZ)V
.end method

.method private native nativeUpdatePosition(JIII)I
.end method

.method private native nativeUpdateSelfOrientation(JFFFFFFFFF)I
.end method


# virtual methods
.method public enableAudioSpatialRender(Z)V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-direct {p0, v1, v2, p1}, Lcom/ss/bytertc/engine/NativePositionAudioRender;->nativeEnableAudioSpatialRender(JZ)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public release()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const-wide/16 v1, 0x0

    :try_start_0
    iput-wide v1, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public updatePosition(Lcom/ss/bytertc/engine/data/Position;)I
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget v4, p1, Lcom/ss/bytertc/engine/data/Position;->x:I

    iget v5, p1, Lcom/ss/bytertc/engine/data/Position;->y:I

    iget v6, p1, Lcom/ss/bytertc/engine/data/Position;->z:I

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ss/bytertc/engine/NativePositionAudioRender;->nativeUpdatePosition(JIII)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public updateSelfOrientation(Lcom/ss/bytertc/engine/data/HumanOrientation;)I
    .locals 13

    iget-object v0, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/NativePositionAudioRender;->mNaiveInstance:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->forward:Lcom/ss/bytertc/engine/data/Orientation;

    iget v4, v1, Lcom/ss/bytertc/engine/data/Orientation;->x:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->forward:Lcom/ss/bytertc/engine/data/Orientation;

    iget v5, v1, Lcom/ss/bytertc/engine/data/Orientation;->y:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->forward:Lcom/ss/bytertc/engine/data/Orientation;

    iget v6, v1, Lcom/ss/bytertc/engine/data/Orientation;->z:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->right:Lcom/ss/bytertc/engine/data/Orientation;

    iget v7, v1, Lcom/ss/bytertc/engine/data/Orientation;->x:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->right:Lcom/ss/bytertc/engine/data/Orientation;

    iget v8, v1, Lcom/ss/bytertc/engine/data/Orientation;->y:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->right:Lcom/ss/bytertc/engine/data/Orientation;

    iget v9, v1, Lcom/ss/bytertc/engine/data/Orientation;->z:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->up:Lcom/ss/bytertc/engine/data/Orientation;

    iget v10, v1, Lcom/ss/bytertc/engine/data/Orientation;->x:F

    iget-object v1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->up:Lcom/ss/bytertc/engine/data/Orientation;

    iget v11, v1, Lcom/ss/bytertc/engine/data/Orientation;->y:F

    iget-object p1, p1, Lcom/ss/bytertc/engine/data/HumanOrientation;->up:Lcom/ss/bytertc/engine/data/Orientation;

    iget v12, p1, Lcom/ss/bytertc/engine/data/Orientation;->z:F

    move-object v1, p0

    invoke-direct/range {v1 .. v12}, Lcom/ss/bytertc/engine/NativePositionAudioRender;->nativeUpdateSelfOrientation(JFFFFFFFFF)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
