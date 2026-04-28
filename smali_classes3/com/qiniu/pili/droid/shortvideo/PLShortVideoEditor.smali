.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;
.super Ljava/lang/Object;
.source "PLShortVideoEditor.java"


# instance fields
.field private mEditSetting:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

.field private mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;


# direct methods
.method public constructor <init>(Landroid/opengl/GLSurfaceView;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-direct {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->editor_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public constructor <init>(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mEditSetting:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;-><init>(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->editor_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method


# virtual methods
.method public addGifWatermark(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_image:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public addImageView(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_image:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public addMixAudioFile(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public addPaintView(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_paint:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public addTextView(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_text:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public cancelSave()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b()V

    return-void
.end method

.method public getAudioMixFileDuration()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->d()I

    move-result v0

    return v0
.end method

.method public getBuiltinFilterList()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->e()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPosition()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->f()I

    move-result v0

    return v0
.end method

.method public getDurationMs()J
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mEditSetting:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    return-wide v0
.end method

.method public muteOriginAudio(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Z)V

    return-void
.end method

.method public pausePlayback()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->g()V

    return-void
.end method

.method public removeGifWatermark(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    return-void
.end method

.method public removeImageView(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V

    return-void
.end method

.method public removeMixAudioFile(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    return-void
.end method

.method public removePaintView(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V

    return-void
.end method

.method public removeTextView(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V

    return-void
.end method

.method public resumePlayback()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->h()V

    return-void
.end method

.method public save()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->save(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V

    return-void
.end method

.method public save(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->save(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    return-void
.end method

.method public save(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    return-void
.end method

.method public seekTo(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(I)V

    return-void
.end method

.method public setAudioMixAsset(Landroid/content/res/AssetFileDescriptor;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Landroid/content/res/AssetFileDescriptor;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setAudioMixFile(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setAudioMixFileRange(JJ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(JJ)V

    return-void
.end method

.method public setAudioMixLooping(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Z)V

    return-void
.end method

.method public setAudioMixVolume(FF)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(FF)V

    return-void
.end method

.method public setBuiltinFilter(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_filter:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setDisplayMode(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    return-void
.end method

.method public setEffectPlugin(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V

    return-void
.end method

.method public setExternalFilter(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_filter:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMVEffect(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_mv:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setPlaybackLoop(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Z)V

    return-void
.end method

.method public setRotation(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_rotate:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setSpeed(D)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(D)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_speed:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setSpeed(DZ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(DZ)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_speed:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setSpeedTimeRanges(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/util/List;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_speed:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setVideoEditSetting(Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V
    .locals 1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mEditSetting:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V

    return-void
.end method

.method public setVideoEncodeSetting(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    return-void
.end method

.method public setVideoPlayerListener(Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;)V

    return-void
.end method

.method public setVideoRange(JJ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(JJ)V

    return-void
.end method

.method public setVideoSaveListener(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public setViewTimeline(Landroid/view/View;JJ)V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Landroid/view/View;JJ)V

    return-void
.end method

.method public setWatermark(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_watermark:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public startPlayback()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->startPlayback(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V

    return-void
.end method

.method public startPlayback(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->startPlayback(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    return-void
.end method

.method public startPlayback(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->edit_preview:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public stopPlayback()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->i()V

    return-void
.end method

.method public updateGifWatermark(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    return-void
.end method

.method public updatePreviewWatermark(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    return-void
.end method

.method public updateSaveWatermark(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEditor;->mShortVideoEditorCore:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    return-void
.end method
