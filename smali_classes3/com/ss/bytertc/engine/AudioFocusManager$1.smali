.class Lcom/ss/bytertc/engine/AudioFocusManager$1;
.super Ljava/lang/Object;
.source "AudioFocusManager.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/AudioFocusManager;-><init>(Landroid/content/Context;Lcom/ss/bytertc/engine/AudioFocusManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field audioManager:Landroid/media/AudioManager;

.field final synthetic this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/AudioFocusManager;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    iput-object p2, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "audio"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->audioManager:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 2

    const/4 v0, -0x2

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->stopSpeakerphone()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->stopMicrophone()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->higherVolume()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->startSpeakerphone()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->startMicrophone()V

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    if-ne p1, v1, :cond_2

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->stopSpeakerphone()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->stopMicrophone()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$100(Lcom/ss/bytertc/engine/AudioFocusManager;Z)V

    goto :goto_0

    :cond_2
    const/4 v0, -0x3

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager$1;->this$0:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-static {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/ss/bytertc/engine/AudioFocusManager$Callback;->lowerVolume()V

    :cond_3
    :goto_0
    return-void
.end method
