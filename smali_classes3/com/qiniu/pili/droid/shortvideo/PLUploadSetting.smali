.class public Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
.super Ljava/lang/Object;
.source "PLUploadSetting.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PLUploadSetting"


# instance fields
.field private mChunkSize:I

.field private mConnectTimeout:I

.field private mIsHttpsEnabled:Z

.field private mParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPutThreshhold:I

.field private mResponseTimeout:I

.field private mZone:Lcom/qiniu/android/common/Zone;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x200000

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mChunkSize:I

    const/high16 v0, 0x400000

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mPutThreshhold:I

    const/16 v0, 0xa

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mConnectTimeout:I

    const/16 v0, 0x3c

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mResponseTimeout:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mIsHttpsEnabled:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mParams:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mChunkSize:I

    return v0
.end method

.method public getConnectTimeout()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mConnectTimeout:I

    return v0
.end method

.method public getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method public getPutThreshhold()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mPutThreshhold:I

    return v0
.end method

.method public getResponseTimeout()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mResponseTimeout:I

    return v0
.end method

.method public getZone()Lcom/qiniu/android/common/Zone;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    return-object v0
.end method

.method public isHttpsEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mIsHttpsEnabled:Z

    return v0
.end method

.method public setChunkSize(I)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mChunkSize:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setChunkSize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setConnectTimeout(I)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mConnectTimeout:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setConnectTimeout: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setHttpsEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mIsHttpsEnabled:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setHttpsEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setParams(Ljava/util/Map;)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;"
        }
    .end annotation

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mParams:Ljava/util/Map;

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "PLUploadSetting"

    const-string/jumbo v1, "setParams"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setPutThreshhold(I)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mPutThreshhold:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPutThreshhold: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setResponseTimeout(I)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mResponseTimeout:I

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setResponseTimeout: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setZone(Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/android/common/FixedZone;->zoneAs0:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/android/common/FixedZone;->zoneNa0:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/qiniu/android/common/FixedZone;->zone2:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/qiniu/android/common/FixedZone;->zone1:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/qiniu/android/common/FixedZone;->zone0:Lcom/qiniu/android/common/Zone;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->mZone:Lcom/qiniu/android/common/Zone;

    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setZone: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLUploadSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
