.class public final Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;
.super Ljava/lang/Object;
.source "PLScreenRecorder.java"


# static fields
.field public static final REQUEST_CODE:I = 0x7d8


# instance fields
.field private mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-direct {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    return-void
.end method


# virtual methods
.method public inputAudioFrame([BJ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a([BJ)V

    return-void
.end method

.method public isRecording()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b()Z

    move-result v0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(IILandroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public prepare(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)Z

    move-result p1

    return p1
.end method

.method public requestScreenRecord()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->c()V

    return-void
.end method

.method public setAudioFrameListener(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V

    return-void
.end method

.method public setRecordStateListener(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V

    return-void
.end method

.method public start()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->d()V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method public stop()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->mScreenRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->e()V

    return-void
.end method
