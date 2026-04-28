.class public Lcom/qiniu/pili/droid/shortvideo/core/h;
.super Ljava/lang/Object;
.source "SectionInfo.java"


# instance fields
.field public a:Ljava/io/File;

.field public b:I

.field public c:I

.field public d:J

.field public e:J

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIJJII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->a:Ljava/io/File;

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->b:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->c:I

    iput-wide p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->d:J

    iput-wide p6, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->e:J

    iput p8, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->f:I

    iput p9, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->g:I

    return-void
.end method

.method public static a(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/core/h;
    .locals 11

    new-instance v10, Lcom/qiniu/pili/droid/shortvideo/core/h;

    const-string v0, "fileName"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "audioIndex"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string/jumbo v0, "videoIndex"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string/jumbo v0, "startTimeMs"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v0, "durationMs"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v0, "audioFrameNum"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string/jumbo v0, "videoFrameNum"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/qiniu/pili/droid/shortvideo/core/h;-><init>(Ljava/lang/String;IIJJII)V

    return-object v10
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "fileName"

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "audioIndex"

    :try_start_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->b:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string/jumbo v1, "videoIndex"

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->c:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string/jumbo v1, "startTimeMs"

    :try_start_3
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->d:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v1, "durationMs"

    :try_start_4
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->e:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    const-string v1, "audioFrameNum"

    :try_start_5
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->f:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    const-string/jumbo v1, "videoFrameNum"

    :try_start_6
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/h;->g:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    return-object v0

    :catch_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "SectionInfo"

    const-string v2, "Error on saving to json string"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method
