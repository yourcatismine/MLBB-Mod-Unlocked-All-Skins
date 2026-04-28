.class public Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;
.super Ljava/lang/Object;
.source "PLFaceBeautySetting.java"


# static fields
.field private static final BEAUTY_LEVEL:Ljava/lang/String; = "beautyLevel"

.field private static final ENABLED:Ljava/lang/String; = "enabled"

.field private static final REDDEN:Ljava/lang/String; = "redden"

.field public static final TAG:Ljava/lang/String; = "PLFaceBeautySetting"

.field private static final WHITEN:Ljava/lang/String; = "whiten"


# instance fields
.field private mBeautyLevel:F

.field private mEnabled:Z

.field private mRedden:F

.field private mWhiten:F


# direct methods
.method public constructor <init>(FFF)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mEnabled:Z

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mBeautyLevel:F

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mRedden:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mWhiten:F

    return-void
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;
    .locals 5

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    const-string v1, "beautyLevel"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string/jumbo v2, "whiten"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    const-string v3, "redden"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;-><init>(FFF)V

    const-string v1, "enabled"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->setEnable(Z)V

    return-object v0
.end method


# virtual methods
.method public getBeautyLevel()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mBeautyLevel:F

    return v0
.end method

.method public getRedden()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mRedden:F

    return v0
.end method

.method public getWhiten()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mWhiten:F

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mEnabled:Z

    return v0
.end method

.method public setBeautyLevel(F)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mBeautyLevel:F

    return-void
.end method

.method public setEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mEnabled:Z

    return-void
.end method

.method public setRedden(F)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mRedden:F

    return-void
.end method

.method public setWhiten(F)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mWhiten:F

    return-void
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "enabled"

    :try_start_0
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mEnabled:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "beautyLevel"

    :try_start_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mBeautyLevel:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string/jumbo v1, "whiten"

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mWhiten:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, "redden"

    :try_start_3
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->mRedden:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
