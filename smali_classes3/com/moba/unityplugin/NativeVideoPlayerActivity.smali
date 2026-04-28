.class public Lcom/moba/unityplugin/NativeVideoPlayerActivity;
.super Landroid/app/Activity;
.source "NativeVideoPlayerActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NativeVideoPlayerActivity"


# instance fields
.field private mCallbackObjectName:Ljava/lang/String;

.field private mCloseCallbackFunc:Ljava/lang/String;

.field private mCompleteCallbackFunc:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCallbackObjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCloseCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCloseCallbackFunc:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCompleteCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCompleteCallbackFunc:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private getSystemUiVisibility()I
    .locals 1

    const/16 v0, 0x1706

    return v0
.end method

.method private setSystemUI()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v0

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->getSystemUiVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->setSystemUI()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string/jumbo v1, "screenOrientation"

    const-string v2, "6"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->setRequestedOrientation(I)V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x103000a

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->setTheme(I)V

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->setSystemUI()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCreate, setSystemUI, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "NativeVideoPlayerActivity"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    if-eqz v0, :cond_1

    const-string p1, "callbackObjectName"

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCallbackObjectName:Ljava/lang/String;

    const-string p1, "completeCallbackFunc"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCompleteCallbackFunc:Ljava/lang/String;

    const-string p1, "closeCallbackFunc"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->mCloseCallbackFunc:Ljava/lang/String;

    const-string/jumbo p1, "videoPath"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "skipTime"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "skipText"

    const-string v3, "Skip"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;-><init>(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)V

    invoke-static {p0, p1, v1, v0, v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->Play(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->finish()V

    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->Destroy()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->Pause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->Resume()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->setSystemUI()V

    :cond_0
    return-void
.end method
