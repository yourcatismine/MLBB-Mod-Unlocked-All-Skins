.class public Lcom/qiniu/pili/droid/shortvideo/core/n;
.super Lcom/qiniu/pili/droid/shortvideo/core/p;
.source "ShortVideoMixRecorderCore.java"


# instance fields
.field private F0:Landroid/content/Context;

.field private G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

.field private H0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private I0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

.field private J0:Lcom/qiniu/droid/shortvideo/r/b;

.field private K0:Lcom/qiniu/droid/shortvideo/s/f;

.field private L0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private M0:Z

.field private N0:Z

.field private O0:Z

.field private P0:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private Q0:Ljava/lang/String;

.field private R0:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

.field private S0:F

.field private T0:F

.field private U0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private V0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->M0:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->N0:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->O0:Z

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->P0:Ljava/util/Stack;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;->SPEAKERPHONE_MODE:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->R0:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->S0:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->T0:F

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/n$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/n$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/n;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->U0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/n$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/n;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->V0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->F0:Landroid/content/Context;

    return-void
.end method

.method private C()V
    .locals 3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->N0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->hasAudio()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/String;Z)V

    :cond_1
    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->M0:Z

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Z)V

    return-void
.end method

.method private D()Z
    .locals 2

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->N0:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->M0:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->R0:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;->EARPHONE_MODE:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/n;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->L0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/n;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/n;->d(Ljava/lang/String;)V

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .locals 9

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "mixVideo +"

    const-string v2, "ShortVideoMixRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->K0:Lcom/qiniu/droid/shortvideo/s/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/f;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->F0:Landroid/content/Context;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->H0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v8, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->Q0:Ljava/lang/String;

    move-object v3, v0

    move-object v7, p1

    invoke-direct/range {v3 .. v8}, Lcom/qiniu/droid/shortvideo/s/f;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->K0:Lcom/qiniu/droid/shortvideo/s/f;

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->D()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-direct {p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;-><init>()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->S0:F

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->T0:F

    invoke-direct {v0, v1, v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;-><init>(FF)V

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->K0:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->K0:Lcom/qiniu/droid/shortvideo/s/f;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->V0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "mixVideo -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public A()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancel +"

    const-string v2, "ShortVideoMixRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->K0:Lcom/qiniu/droid/shortvideo/s/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/f;->a()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->e()V

    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancel -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public B()Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->R0:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    return-object v0
.end method

.method public a(Landroid/opengl/GLSurfaceView;Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 11

    move-object v8, p0

    move-object v2, p4

    iput-object v2, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->I0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    move-object v0, p3

    iput-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    move-object/from16 v1, p6

    iput-object v1, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->H0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual/range {p9 .. p9}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getVideoFilepath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->Q0:Ljava/lang/String;

    invoke-static/range {p6 .. p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v4

    iget-object v1, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getCameraVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {v4, v3, v5}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v5

    if-ne v3, v5, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v3

    if-eq v1, v3, :cond_2

    :cond_0
    iget-object v1, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->I0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->getCameraPreviewSizeRatio()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;->calcCameraPreviewSizeRatio(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_PREVIEW_SIZE_RATIO;)D

    move-result-wide v5

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v3

    invoke-virtual/range {p9 .. p9}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v7

    sget-object v9, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne v7, v9, :cond_1

    int-to-double v9, v1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v5

    double-to-int v3, v9

    :cond_1
    invoke-virtual {v4, v1, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    :cond_2
    invoke-static/range {p9 .. p9}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->fromSetting(Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-result-object v7

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getCameraRecodingCachePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setVideoFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    move-object/from16 v3, p5

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    invoke-super/range {v0 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/r/b;

    move-object v1, p2

    invoke-direct {v0, p2}, Lcom/qiniu/droid/shortvideo/r/b;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    iget-object v1, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Ljava/lang/String;)V

    iget-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Z)V

    iget-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    iget-object v1, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->G0:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    iget-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    iget-object v0, v8, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->g()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->C()V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setAudioMixMode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoMixRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->R0:Lcom/qiniu/pili/droid/shortvideo/PLAudioMixMode;

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->w:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->f()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->P0:Ljava/util/Stack;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/b;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Ljava/lang/String;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->S0:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->T0:F

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "save +"

    const-string v2, "ShortVideoMixRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->L0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->U0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "save -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c()Lorg/json/JSONObject;
    .locals 8

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->M0:Z

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x0

    const/4 v6, 0x1

    cmpl-double v7, v1, v3

    if-nez v7, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x1

    :goto_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "operation_record_camera_capture"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operation_record_microphone_capture"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operation_record_section"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operation_record_mute"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_speed"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_audio_mix"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_video_mix"

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "data_type"

    :try_start_1
    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public e(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoMixRecorderCore"

    const-string v2, "muteMicrophone"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->M0:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->C()V

    return-void
.end method

.method public f(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoMixRecorderCore"

    const-string v2, "muteSampleVideo"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->N0:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->C()V

    return-void
.end method

.method public g()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->P0:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(I)V

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->g()Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized i()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onSurfaceCreated()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->onSurfaceCreated()V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->O0:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->N0:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->O0:Z

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n;->J0:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->e()V

    return-void
.end method
