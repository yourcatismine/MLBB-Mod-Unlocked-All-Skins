.class public final Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;
.super Ljava/lang/Object;
.source "PLShortVideoRecorder.java"


# instance fields
.field private mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    return-void
.end method


# virtual methods
.method public beginSection()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->beginSection(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public beginSection(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_section:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public cancelConcat()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->e()V

    return-void
.end method

.method public captureFrame(Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->captureFrame(Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;Z)V

    return-void
.end method

.method public captureFrame(Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_capture_frame:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public concatSections(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public deleteAllSections()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->f()Z

    move-result v0

    return v0
.end method

.method public deleteLastSection()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->g()Z

    move-result v0

    return v0
.end method

.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->destroy(Z)V

    return-void
.end method

.method public destroy(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Z)V

    return-void
.end method

.method public endSection()Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->c()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->h()Z

    move-result v0

    return v0
.end method

.method public getBuiltinFilterList()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->s()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    move-result-object v0

    return-object v0
.end method

.method public getMaxExposureCompensation()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->t()I

    move-result v0

    return v0
.end method

.method public getMinExposureCompensation()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->u()I

    move-result v0

    return v0
.end method

.method public getMusicPosition()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->j()I

    move-result v0

    return v0
.end method

.method public getZooms()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->v()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isFlashSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->w()Z

    move-result v0

    return v0
.end method

.method public manualFocus(IIII)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(IIII)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_focus:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public mute(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_mute:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public pause()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->q()V

    return-void
.end method

.method public prepare(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 9

    invoke-virtual/range {p7 .. p7}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->IsRecordSpeedVariable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    move-object v5, p4

    invoke-virtual {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    goto :goto_0

    :cond_0
    move-object v5, p4

    :goto_0
    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public prepare(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 9

    invoke-virtual {p6}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->IsRecordSpeedVariable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_microphone_capture:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_camera_capture:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public recoverFromDraft(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLDraft;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->draftbox:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLDraft;->getDraft()Lcom/qiniu/droid/shortvideo/u/b;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/droid/shortvideo/u/b;)Z

    move-result p1

    return p1
.end method

.method public resume()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->r()V

    return-void
.end method

.method public saveToDraftBox(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->draftbox:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final setAudioFrameListener(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V

    return-void
.end method

.method public setBuiltinFilter(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_filter:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public final setCameraParamSelectListener(Lcom/qiniu/pili/droid/shortvideo/PLCameraParamSelectListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraParamSelectListener;)V

    return-void
.end method

.method public final setCameraPreviewListener(Lcom/qiniu/pili/droid/shortvideo/PLCameraPreviewListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraPreviewListener;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_preview:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setEffectPlugin(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V

    return-void
.end method

.method public setExposureCompensation(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_exposure:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setExternalFilter(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_filter:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setFlashEnabled(Z)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_flash:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->z()Z

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->y()Z

    move-result p1

    :goto_0
    return p1
.end method

.method public setFocusListener(Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;)V

    return-void
.end method

.method public setMirrorForEncode(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->c(Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_mirror:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMirrorForPreview(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->d(Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_mirror:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMusicAsset(Landroid/content/res/AssetFileDescriptor;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/res/AssetFileDescriptor;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMusicFile(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMusicPosition(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(I)V

    return-void
.end method

.method public setRecordSpeed(D)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(D)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_speed:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public final setRecordStateListener(Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;)V

    return-void
.end method

.method public setTextureRotation(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->c(I)V

    return-void
.end method

.method public setTextureScale(FF)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(FF)V

    return-void
.end method

.method public final setVideoFilterListener(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->setVideoFilterListener(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    return-void
.end method

.method public final setVideoFilterListener(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_custom_effect:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setWatermark(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_watermark:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setZoom(F)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(F)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_zoom:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public switchCamera()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->x()V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_switch_camera:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public switchCamera(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_switch_camera:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public updateFaceBeautySetting(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoRecorder;->mShortVideoCore:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_beauty:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method
