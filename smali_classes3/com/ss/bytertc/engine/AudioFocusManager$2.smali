.class Lcom/ss/bytertc/engine/AudioFocusManager$2;
.super Ljava/lang/Object;
.source "AudioFocusManager.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/AudioFocusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/AudioFocusManager;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/AudioFocusManager;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$200(Lcom/ss/bytertc/engine/AudioFocusManager;)Landroid/media/AudioManager;

    move-result-object p1

    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$300(Lcom/ss/bytertc/engine/AudioFocusManager;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$400(Lcom/ss/bytertc/engine/AudioFocusManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result p1

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v0, v2}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {v1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$400(Lcom/ss/bytertc/engine/AudioFocusManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result p1

    :goto_0
    if-ne p1, v2, :cond_1

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->startMicrophone()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->startSpeakerphone()V

    :cond_1
    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$2;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$302(Lcom/ss/bytertc/engine/AudioFocusManager;Z)Z

    :cond_2
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
