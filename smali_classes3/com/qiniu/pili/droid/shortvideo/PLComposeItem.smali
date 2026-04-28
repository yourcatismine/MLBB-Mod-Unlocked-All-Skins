.class public Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;
.super Ljava/lang/Object;
.source "PLComposeItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "PLComposeItem"


# instance fields
.field private mDurationMs:J

.field private mFilePath:Ljava/lang/String;

.field private mItemType:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

.field private mTransitionTimeMs:J

.field private mTransitionType:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    const-wide/16 v0, 0x5dc

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionTimeMs:J

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->IMAGE:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mItemType:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mFilePath:Ljava/lang/String;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal path: filePath is wrong!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getDurationMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    return-wide v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mItemType:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    return-object v0
.end method

.method public getTransitionTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionTimeMs:J

    return-wide v0
.end method

.method public getTransitionType()Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionType:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-object v0
.end method

.method public setDurationMs(J)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mItemType:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v0, v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->TAG:Ljava/lang/String;

    const-string v0, "The item type is video, needn\'t to set duration, because the duration is the video\'s duration."

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    return-object p0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "durationMs must be greater than 0!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFilePath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mFilePath:Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal path: filePath is wrong!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setItemType(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;)V
    .locals 4

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mItemType:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne p1, v0, :cond_0

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mFilePath:Ljava/lang/String;

    invoke-direct {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "the item type is video, duration is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setTransitionTimeMs(J)Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionTimeMs:J

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "transitionTimeMs must be greater than or equal to 0!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setTransitionType(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionType:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "FilePath"

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "DurationMs"

    :try_start_1
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mDurationMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "TransitionTimeMs"

    :try_start_2
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->mTransitionTimeMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
