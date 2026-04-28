.class public Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;
.super Ljava/lang/Object;
.source "PLVideoEditSetting.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PLVideoEditSetting"


# instance fields
.field private mDestFilepath:Ljava/lang/String;

.field private mIsGifPreviewEnabled:Z

.field private mIsKeepOriginFile:Z

.field private mSourceFilepath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsKeepOriginFile:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsGifPreviewEnabled:Z

    return-void
.end method


# virtual methods
.method public getDestFilepath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mDestFilepath:Ljava/lang/String;

    return-object v0
.end method

.method public getSourceFilepath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mSourceFilepath:Ljava/lang/String;

    return-object v0
.end method

.method public isGifPreviewEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsGifPreviewEnabled:Z

    return v0
.end method

.method public isKeepOriginFile()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsKeepOriginFile:Z

    return v0
.end method

.method public setDestFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;
    .locals 3

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mDestFilepath:Ljava/lang/String;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setDestFilepath: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLVideoEditSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setGifPreviewEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsGifPreviewEnabled:Z

    return-object p0
.end method

.method public setKeepOriginFile(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;
    .locals 3

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mIsKeepOriginFile:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setKeepOriginFile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLVideoEditSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSourceFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;
    .locals 3

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->mSourceFilepath:Ljava/lang/String;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setSourceFilepath: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLVideoEditSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
