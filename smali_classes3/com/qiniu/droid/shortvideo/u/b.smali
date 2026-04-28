.class public Lcom/qiniu/droid/shortvideo/u/b;
.super Ljava/lang/Object;
.source "Draft.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/core/h;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

.field private d:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

.field private e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private f:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

.field private g:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

.field private h:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/qiniu/droid/shortvideo/u/b;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->a:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a()Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    return-object v0
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->c:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->d:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->h:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/u/b;->a:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/Stack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Lcom/qiniu/pili/droid/shortvideo/core/h;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public b()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->c:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    return-object v0
.end method

.method public c()Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    return-object v0
.end method

.method public d()Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->d:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    return-object v0
.end method

.method public e()Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->h:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    return-object v0
.end method

.method public f()Ljava/util/Stack;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Stack<",
            "Lcom/qiniu/pili/droid/shortvideo/core/h;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/core/h;

    invoke-virtual {v0, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public h()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object v0
.end method

.method public i()Lorg/json/JSONObject;
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v2, "tag"

    :try_start_1
    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/u/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->c:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v2, :cond_1

    const-string v3, "PLCameraSetting"

    :try_start_2
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->d:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    if-eqz v2, :cond_2

    const-string v3, "PLMicrophoneSetting"

    :try_start_3
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v2, :cond_3

    const-string v3, "PLVideoEncodeSetting"

    :try_start_4
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    if-eqz v2, :cond_4

    const-string v3, "PLAudioEncodeSetting"

    :try_start_5
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v2, :cond_5

    const-string v3, "PLFaceBeautySetting"

    :try_start_6
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/u/b;->h:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    if-eqz v2, :cond_6

    const-string v3, "PLRecordSetting"

    :try_start_7
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/u/b;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qiniu/pili/droid/shortvideo/core/h;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/core/h;->a()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_7
    const-string/jumbo v3, "sections"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_0

    return-object v0

    :catch_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "Draft"

    const-string v3, "Error on toJSON, failed to create tag"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_1
    return-object v1
.end method
