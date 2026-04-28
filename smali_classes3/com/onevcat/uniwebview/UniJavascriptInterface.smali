.class public Lcom/onevcat/uniwebview/UniJavascriptInterface;
.super Ljava/lang/Object;
.source "UniJavascriptInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;
    }
.end annotation


# instance fields
.field private mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmJavascriptListener(Lcom/onevcat/uniwebview/UniJavascriptInterface;)Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;
    .locals 0

    iget-object p0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmJavascriptListener(Lcom/onevcat/uniwebview/UniJavascriptInterface;Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V
    .locals 0

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    return-void
.end method

.method public constructor <init>(Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    return-void
.end method


# virtual methods
.method public GetDeviceInfo()Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;->GetDeviceInfo()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public OnClose()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;-><init>(Lcom/onevcat/uniwebview/UniJavascriptInterface;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;->OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public OpenWeb(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;->OpenWeb(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public SetWebViewOrientation(I)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;->SetWebViewOrientation(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface;->mJavascriptListener:Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    return-void
.end method
