.class Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$1;
.super Ljava/lang/Object;
.source "MultiProcessWebViewActivity.java"

# interfaces
.implements Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$1;->this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAddJavaScriptFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAnimationFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onDialogClose(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 0

    return-void
.end method

.method public onDialogClosedByBackButton(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 0

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$1;->this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->onBackPressed()V

    return-void
.end method

.method public onDialogKeyDown(Lcom/onevcat/uniwebview/UniWebViewDialog;I)V
    .locals 0

    return-void
.end method

.method public onHideTransitionFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onJavaScriptFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onLoadResource(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPageFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setShowSpinnerWhileLoading(Z)V

    :cond_0
    return-void
.end method

.method public onPageStarted(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProgressChanged(Lcom/onevcat/uniwebview/UniWebViewDialog;I)V
    .locals 0

    return-void
.end method

.method public onReceivedError(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSendMessageReceived(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onShowTransitionFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onToggledFullscreen(Lcom/onevcat/uniwebview/UniWebViewDialog;Z)V
    .locals 0

    return-void
.end method

.method public shouldOverrideUrlLoading(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
