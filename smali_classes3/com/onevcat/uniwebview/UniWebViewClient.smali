.class Lcom/onevcat/uniwebview/UniWebViewClient;
.super Landroid/webkit/WebViewClient;
.source "UniWebViewClient.java"


# instance fields
.field public dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

.field private httpStatusCode:I

.field private loadingSuccess:Z

.field private sslErrored:Z

.field private userStopped:Z


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 1

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    const/16 v0, 0xc8

    iput v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->httpStatusCode:I

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    return-void
.end method

.method private showHttpAuthDialog(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v2, "User Name"

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v2, "Password"

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Authorization Required"

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewClient$2;

    move-object v2, v1

    move-object v3, p0

    move-object v6, p1

    move-object v7, p3

    move-object v8, p4

    move-object v9, p2

    invoke-direct/range {v2 .. v9}, Lcom/onevcat/uniwebview/UniWebViewClient$2;-><init>(Lcom/onevcat/uniwebview/UniWebViewClient;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/HttpAuthHandler;)V

    const-string p1, "OK"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/onevcat/uniwebview/UniWebViewClient$1;

    invoke-direct {p3, p0, p2}, Lcom/onevcat/uniwebview/UniWebViewClient$1;-><init>(Lcom/onevcat/uniwebview/UniWebViewClient;Landroid/webkit/HttpAuthHandler;)V

    const-string p2, "Cancel"

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-interface {p1, v0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onLoadResource(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setLoading(Z)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSpinner()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    iget-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->loadingSuccess:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->sslErrored:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    const/16 v1, -0x4b2

    const-string/jumbo v2, "ssl error"

    invoke-interface {p1, v0, v1, v2, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onReceivedError(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->userStopped:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    const/16 v1, -0x3e7

    const-string v2, "Operation cancelled."

    invoke-interface {p1, v0, v1, v2, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onReceivedError(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->httpStatusCode:I

    invoke-interface {p1, v0, v1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onPageFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    const/4 p3, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p3}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setLoading(Z)V

    :cond_0
    iput-boolean p3, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->loadingSuccess:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->userStopped:Z

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->sslErrored:Z

    const/16 p1, 0xc8

    iput p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->httpStatusCode:I

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->isShowSpinnerWhileLoading()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->showSpinner()V

    :cond_1
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object p3, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-interface {p1, p3, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onPageStarted(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->loadingSuccess:Z

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSpinner()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object p1, p1, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-interface {p1, v0, p2, p3, p4}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onReceivedError(Lcom/onevcat/uniwebview/UniWebViewDialog;ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p2}, Landroid/webkit/HttpAuthHandler;->useHttpAuthUsernamePassword()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p3, p4}, Landroid/webkit/WebView;->getHttpAuthUsernamePassword(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move-object v0, v1

    :goto_0
    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {p2, v1, v0}, Landroid/webkit/HttpAuthHandler;->proceed(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getShowHTTPAuthPopUpWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/onevcat/uniwebview/UniWebViewClient;->showHttpAuthDialog(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Landroid/webkit/HttpAuthHandler;->cancel()V

    :goto_1
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .locals 1

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p1

    iput p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->httpStatusCode:I

    :cond_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    const/4 p1, 0x1

    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v0, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getSslExceptionDomains()Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->sslErrored:Z

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->sslErrored:Z

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    :goto_0
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 0

    :try_start_0
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->reload()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public setUserStopped(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->userStopped:Z

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-interface {v0, v1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->shouldOverrideUrlLoading(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "file://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewClient;->dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getHeaders()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
