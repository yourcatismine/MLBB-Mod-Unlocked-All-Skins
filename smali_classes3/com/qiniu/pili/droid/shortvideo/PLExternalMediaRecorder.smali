.class public Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;
.super Ljava/lang/Object;
.source "PLExternalMediaRecorder.java"


# instance fields
.field private mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-direct {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    return-void
.end method


# virtual methods
.method public inputAudioFrame([BIJ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a([BIJ)V

    return-void
.end method

.method public inputVideoFrame([BIIIJ)V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a([BIIIJ)V

    return-void
.end method

.method public isRecording()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->b()Z

    move-result v0

    return v0
.end method

.method public prepare(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Z

    move-result p1

    return p1
.end method

.method public setRecordStateListener(Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;)V

    return-void
.end method

.method public start()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->c()V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_external_media:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method public stop()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLExternalMediaRecorder;->mExternalMediaRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/d;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->d()V

    return-void
.end method
