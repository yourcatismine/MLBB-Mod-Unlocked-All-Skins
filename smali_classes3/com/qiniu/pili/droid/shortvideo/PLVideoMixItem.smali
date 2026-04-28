.class public Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
.super Ljava/lang/Object;
.source "PLVideoMixItem.java"


# instance fields
.field private mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private mLooping:Z

.field private mStartTimeMs:I

.field private mVideoPath:Ljava/lang/String;

.field private mVideoRect:Landroid/graphics/Rect;

.field private mVolume:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVolume:F

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-void
.end method


# virtual methods
.method public getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-object v0
.end method

.method public getStartTimeMs()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mStartTimeMs:I

    return v0
.end method

.method public getVideoPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVideoPath:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoRect()Landroid/graphics/Rect;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVideoRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getVolume()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVolume:F

    return v0
.end method

.method public isLooping()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mLooping:Z

    return v0
.end method

.method public setDisplayMode(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-object p0
.end method

.method public setLooping(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mLooping:Z

    return-object p0
.end method

.method public setStartTimeMs(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mStartTimeMs:I

    return-object p0
.end method

.method public setVideoPath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVideoPath:Ljava/lang/String;

    return-object p0
.end method

.method public setVideoRect(Landroid/graphics/Rect;)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVideoRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public setVolume(F)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->mVolume:F

    return-object p0
.end method
