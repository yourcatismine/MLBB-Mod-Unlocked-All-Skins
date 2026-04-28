.class public Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;
.super Landroid/app/Activity;
.source "MultiProcessWebViewActivity.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MultiWebView"


# instance fields
.field private dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

.field private originOrientation:I

.field private screenHeight:I

.field private screenWidth:I


# direct methods
.method static bridge synthetic -$$Nest$fgetdialog(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)Lcom/onevcat/uniwebview/UniWebViewDialog;
    .locals 0

    iget-object p0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->originOrientation:I

    return-void
.end method

.method private getCurrentWindowMetrics()V
    .locals 2

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenWidth:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenHeight:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private getSystemUiVisibility()I
    .locals 1

    const/16 v0, 0x1706

    return v0
.end method

.method private setSize()V
    .locals 3

    invoke-direct {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getCurrentWindowMetrics()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenWidth:I

    iget v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenHeight:I

    invoke-virtual {v0, v1, v2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setSize(II)V

    :cond_0
    return-void
.end method

.method private setSystemUI()V
    .locals 2

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getSystemUiVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->finish()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    iget v1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->originOrientation:I

    if-eq v0, v1, :cond_0

    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->originOrientation:I

    invoke-direct {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->setSize()V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    const-string v0, ""

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->requestWindowFeature(I)Z

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-direct {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->setSystemUI()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v2, "url"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "UVPortraitH5=true"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    const-string v2, "orientation=portrait"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_0

    goto :goto_1

    :cond_0
    const-string v2, "UVAutoRotationH5=true"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_2

    const-string v2, "orientation=autorotation"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->setRequestedOrientation(I)V

    goto :goto_2

    :cond_2
    :goto_0
    const-string v2, "UVAutoRotationH5=true|"

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->setRequestedOrientation(I)V

    goto :goto_2

    :cond_3
    :goto_1
    const-string v2, "UVPortraitH5=true|"

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->setRequestedOrientation(I)V

    :goto_2
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewDialog;

    new-instance v3, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$1;

    invoke-direct {v3, p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$1;-><init>(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)V

    invoke-direct {v2, p0, v3}, Lcom/onevcat/uniwebview/UniWebViewDialog;-><init>(Landroid/app/Activity;Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;)V

    iput-object v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v2, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setShowSpinnerWhileLoading(Z)V

    iget-object v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addToolBarView()V

    iget-object v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v2, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->load(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->getCurrentWindowMetrics()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenWidth:I

    iget v3, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->screenHeight:I

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v2, v3}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setFrame(IIII)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->goForeground()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    iget-object v2, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v6, 0x3dcccccd    # 0.1f

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {v2 .. v7}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setShow(ZZIFLjava/lang/String;)Z

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setBlockNetworkImageWhenPageStarted(Z)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    new-instance v0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;-><init>(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)V

    invoke-virtual {p1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addJavascriptInterface(Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V

    invoke-static {v1}, Lcom/onevcat/uniwebview/UniWebView;->setAllowAutoPlay(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCreate : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->finish()V

    :goto_3
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->destroy()V

    :cond_0
    return-void
.end method
