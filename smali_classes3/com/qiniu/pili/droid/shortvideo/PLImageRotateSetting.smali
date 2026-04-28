.class public Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
.super Ljava/lang/Object;
.source "PLImageRotateSetting.java"


# instance fields
.field private mBackgroundImageUri:Landroid/net/Uri;

.field private mCircleTimeMs:J

.field private mRotateImageHeight:I

.field private mRotateImageUri:Landroid/net/Uri;

.field private mRotateImageWidth:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageWidth:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageHeight:I

    const-wide/16 v0, 0x2710

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mCircleTimeMs:J

    return-void
.end method


# virtual methods
.method public getBackgroundImageUri()Landroid/net/Uri;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mBackgroundImageUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getCircleTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mCircleTimeMs:J

    return-wide v0
.end method

.method public getRotateImageHeight()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageHeight:I

    return v0
.end method

.method public getRotateImageUri()Landroid/net/Uri;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getRotateImageWidth()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageWidth:I

    return v0
.end method

.method public setBackgroundImageUri(Landroid/net/Uri;)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mBackgroundImageUri:Landroid/net/Uri;

    return-object p0
.end method

.method public setCircleTimeMs(J)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mCircleTimeMs:J

    return-object p0
.end method

.method public setRotateImageHeight(I)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageHeight:I

    return-object p0
.end method

.method public setRotateImageUri(Landroid/net/Uri;)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageUri:Landroid/net/Uri;

    return-object p0
.end method

.method public setRotateImageWidth(I)Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageRotateSetting;->mRotateImageWidth:I

    return-object p0
.end method
