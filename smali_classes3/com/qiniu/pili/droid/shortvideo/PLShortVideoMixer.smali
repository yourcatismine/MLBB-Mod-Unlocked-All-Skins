.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;
.super Ljava/lang/Object;
.source "PLShortVideoMixer.java"


# instance fields
.field private mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/o;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/o;-><init>(Landroid/content/Context;Ljava/lang/String;J)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;->mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;->mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/o;->a()V

    return-void
.end method

.method public mix(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1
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

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;->mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/o;->a(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p2

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->mix_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p2, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;->mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/o;->a(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method public setVideoEncodeSetting(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoMixer;->mShortVideoMixerCore:Lcom/qiniu/pili/droid/shortvideo/core/o;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/o;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    return-void
.end method
