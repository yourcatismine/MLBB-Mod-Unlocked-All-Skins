.class Lcom/moonton/Accountkit/KitWebDialog$1;
.super Landroid/webkit/WebViewClient;
.source "KitWebDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moonton/Accountkit/KitWebDialog;->createWebview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moonton/Accountkit/KitWebDialog;


# direct methods
.method constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->canGoBack()Z

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->canGoForward()Z

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$6(Lcom/moonton/Accountkit/KitWebDialog;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$3(Lcom/moonton/Accountkit/KitWebDialog;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "javascript:LoadPage(\""

    const-string v1, "\",\""

    if-eqz p2, :cond_0

    :try_start_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$12(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$13(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$14(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$15(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",true);"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$12(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$13(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$14(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$15(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\");"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$16(Lcom/moonton/Accountkit/KitWebDialog;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    :cond_2
    :goto_1
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    const-string p2, "about:blank"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    :cond_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    :try_start_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p3}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p3, "do u want to view the web?"

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string p3, "continue"

    new-instance v0, Lcom/moonton/Accountkit/KitWebDialog$1$1;

    invoke-direct {v0, p0, p2}, Lcom/moonton/Accountkit/KitWebDialog$1$1;-><init>(Lcom/moonton/Accountkit/KitWebDialog$1;Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p3, "cancel"

    new-instance v0, Lcom/moonton/Accountkit/KitWebDialog$1$2;

    invoke-direct {v0, p0, p2}, Lcom/moonton/Accountkit/KitWebDialog$1$2;-><init>(Lcom/moonton/Accountkit/KitWebDialog$1;Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    :cond_0
    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->canGoBack()Z

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->canGoForward()Z

    const-string v1, "http://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "https://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "file://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "javascript:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p2}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$1;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    :cond_2
    return v0
.end method
