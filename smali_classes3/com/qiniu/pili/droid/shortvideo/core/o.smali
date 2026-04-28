.class public Lcom/qiniu/pili/droid/shortvideo/core/o;
.super Ljava/lang/Object;
.source "ShortVideoMixerCore.java"


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/s/c;

.field private b:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private c:Ljava/lang/String;

.field private d:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->c:Ljava/lang/String;

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->d:J

    return-void
.end method


# virtual methods
.method public a(I)Lorg/json/JSONObject;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "operation_mix_video"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "data_type"

    :try_start_1
    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/c;->a()V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-void
.end method

.method public a(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;",
            ">;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->e0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p2, :cond_0

    const/16 p1, 0x8

    invoke-interface {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->a:Lcom/qiniu/droid/shortvideo/s/c;

    if-nez v0, :cond_2

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/s/c;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->a:Lcom/qiniu/droid/shortvideo/s/c;

    :cond_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->a:Lcom/qiniu/droid/shortvideo/s/c;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->c:Ljava/lang/String;

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->d:J

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/o;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-object v2, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v7}, Lcom/qiniu/droid/shortvideo/s/c;->a(Ljava/util/List;Ljava/lang/String;JLcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    return-void
.end method
