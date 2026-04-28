.class public final Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;
.super Ljava/lang/Object;
.source "PLShortAudioRecorder.java"


# instance fields
.field private mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    return-void
.end method


# virtual methods
.method public beginSection()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->beginSection(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public beginSection(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_audio_only:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_section:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public cancelConcat()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->e()V

    return-void
.end method

.method public concatSections(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public deleteAllSections()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->f()Z

    move-result v0

    return v0
.end method

.method public deleteLastSection()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->g()Z

    move-result v0

    return v0
.end method

.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->destroy(Z)V

    return-void
.end method

.method public destroy(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Z)V

    return-void
.end method

.method public endSection()Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    move-result v0

    return v0
.end method

.method public getMusicPosition()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->j()I

    move-result v0

    return v0
.end method

.method public mute(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Z)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_mute:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public pause()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->q()V

    return-void
.end method

.method public prepare(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_microphone_capture:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public recoverFromDraft(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLDraft;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->draftbox:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLDraft;->getDraft()Lcom/qiniu/droid/shortvideo/u/b;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/droid/shortvideo/u/b;)Z

    move-result p1

    return p1
.end method

.method public resume()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->r()V

    return-void
.end method

.method public saveToDraftBox(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->draftbox:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final setAudioFrameListener(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V

    return-void
.end method

.method public setMusicAsset(Landroid/content/res/AssetFileDescriptor;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/res/AssetFileDescriptor;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMusicFile(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->record_audio_mix:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMusicPosition(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(I)V

    return-void
.end method

.method public final setRecordStateListener(Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortAudioRecorder;->mShortAudioRecorderCore:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;)V

    return-void
.end method
