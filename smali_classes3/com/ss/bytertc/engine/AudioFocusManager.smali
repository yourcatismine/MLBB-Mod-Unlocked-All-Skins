.class public Lcom/ss/bytertc/engine/AudioFocusManager;
.super Ljava/lang/Object;
.source "AudioFocusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/AudioFocusManager$Callback;
    }
.end annotation


# instance fields
.field private isAudioFocusLoss:Z

.field private mActivityLifecycleCallback:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

.field private mContext:Landroid/content/Context;

.field private onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/ss/bytertc/engine/AudioFocusManager$Callback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->isAudioFocusLoss:Z

    new-instance v0, Lcom/ss/bytertc/engine/AudioFocusManager$2;

    invoke-direct {v0, p0}, Lcom/ss/bytertc/engine/AudioFocusManager$2;-><init>(Lcom/ss/bytertc/engine/AudioFocusManager;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mActivityLifecycleCallback:Landroid/app/Application$ActivityLifecycleCallbacks;

    iput-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    new-instance p2, Lcom/ss/bytertc/engine/AudioFocusManager$1;

    invoke-direct {p2, p0, p1}, Lcom/ss/bytertc/engine/AudioFocusManager$1;-><init>(Lcom/ss/bytertc/engine/AudioFocusManager;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    iget-object p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mContext:Landroid/content/Context;

    instance-of p2, p1, Landroid/app/Application;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/app/Application;

    iget-object p2, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mActivityLifecycleCallback:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, p2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/AudioFocusManager;)Lcom/ss/bytertc/engine/AudioFocusManager$Callback;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/AudioFocusManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->releaseAudioFocus(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/ss/bytertc/engine/AudioFocusManager;)Landroid/media/AudioManager;
    .locals 0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/AudioFocusManager;->getAudioManager()Landroid/media/AudioManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/ss/bytertc/engine/AudioFocusManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->isAudioFocusLoss:Z

    return p0
.end method

.method static synthetic access$302(Lcom/ss/bytertc/engine/AudioFocusManager;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->isAudioFocusLoss:Z

    return p1
.end method

.method static synthetic access$400(Lcom/ss/bytertc/engine/AudioFocusManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p0
.end method

.method private getAudioManager()Landroid/media/AudioManager;
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mAudioManager:Landroid/media/AudioManager;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mAudioManager:Landroid/media/AudioManager;

    return-object v0
.end method

.method private releaseAudioFocus(Z)V
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/AudioFocusManager;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-eqz v0, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/media/AudioFocusRequest$Builder;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v2, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v1, v2}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :goto_0
    iput-boolean p1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->isAudioFocusLoss:Z

    :cond_1
    return-void
.end method


# virtual methods
.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mContext:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Application;

    iget-object v1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->mActivityLifecycleCallback:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/AudioFocusManager;->releaseAudioFocus()V

    return-void
.end method

.method public releaseAudioFocus()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->releaseAudioFocus(Z)V

    return-void
.end method

.method public requestAudioFocus()V
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/AudioFocusManager;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-eqz v0, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v1, v3}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v2, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->onAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v1, v2}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/AudioFocusManager;->isAudioFocusLoss:Z

    :cond_1
    return-void
.end method
