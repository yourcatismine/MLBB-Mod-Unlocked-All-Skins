.class public Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
.super Ljava/lang/Object;
.source "PLRecordSetting.java"


# static fields
.field private static final DISPLAY_MODE:Ljava/lang/String; = "displayMode"

.field private static final MAX_RECORD_DURATION:Ljava/lang/String; = "maxRecordDuration"

.field private static final RECORD_FILE_PATH:Ljava/lang/String; = "recordFilePath"

.field public static final TAG:Ljava/lang/String; = "PLRecordSetting"

.field private static final VIDEO_CACHE_DIR:Ljava/lang/String; = "videoCacheDir"


# instance fields
.field private mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private mIsRecordSpeedVariable:Z

.field private mMaxRecordDuration:J

.field private mRecordFilepath:Ljava/lang/String;

.field private mVideoCacheDir:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x2710

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mMaxRecordDuration:J

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mIsRecordSpeedVariable:Z

    return-void
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;-><init>()V

    const-string v1, "maxRecordDuration"

    const/16 v2, 0x2710

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setMaxRecordDuration(J)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    const-string/jumbo v1, "videoCacheDir"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoCacheDir(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    const-string v1, "recordFilePath"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "displayMode"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setDisplayMode(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    return-object v0
.end method

.method public static fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;-><init>()V

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mMaxRecordDuration:J

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setMaxRecordDuration(J)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mIsRecordSpeedVariable:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setRecordSpeedVariable(Z)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setDisplayMode(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mVideoCacheDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoCacheDir(Ljava/io/File;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mRecordFilepath:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    return-object v0
.end method


# virtual methods
.method public IsRecordSpeedVariable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mIsRecordSpeedVariable:Z

    return v0
.end method

.method public getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-object v0
.end method

.method public getMaxRecordDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mMaxRecordDuration:J

    return-wide v0
.end method

.method public getVideoCacheDir()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mVideoCacheDir:Ljava/io/File;

    return-object v0
.end method

.method public getVideoFilepath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mRecordFilepath:Ljava/lang/String;

    return-object v0
.end method

.method public setDisplayMode(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setDisplayMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLRecordSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setMaxRecordDuration(J)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->h:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mMaxRecordDuration:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setMaxRecordDuration: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " ms"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PLRecordSetting"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setRecordSpeedVariable(Z)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mIsRecordSpeedVariable:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setRecordSpeedVariable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLRecordSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setVideoCacheDir(Ljava/io/File;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mVideoCacheDir:Ljava/io/File;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoCacheDir: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLRecordSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setVideoCacheDir(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoCacheDir(Ljava/io/File;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-result-object p1

    return-object p1
.end method

.method public setVideoFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 3

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mRecordFilepath:Ljava/lang/String;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoFilepath: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLRecordSetting"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "maxRecordDuration"

    :try_start_0
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mMaxRecordDuration:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v1, "videoCacheDir"

    :try_start_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mVideoCacheDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "recordFilePath"

    :try_start_2
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mRecordFilepath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, "displayMode"

    :try_start_3
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->mDisplayMode:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
