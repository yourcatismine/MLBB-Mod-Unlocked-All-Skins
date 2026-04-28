.class public final Lcom/netease/nis/captcha/WebViewCache;
.super Ljava/lang/Object;
.source "WebViewCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/netease/nis/captcha/WebViewCache$b;
    }
.end annotation


# instance fields
.field private final a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/netease/nis/captcha/CaptchaWebView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/netease/nis/captcha/WebViewCache$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/netease/nis/captcha/WebViewCache;-><init>()V

    return-void
.end method

.method private a(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;
    .locals 1

    new-instance v0, Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-direct {v0, p1}, Lcom/netease/nis/captcha/CaptchaWebView;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static synthetic a(Lcom/netease/nis/captcha/WebViewCache;Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;
    .locals 0

    invoke-direct {p0, p1}, Lcom/netease/nis/captcha/WebViewCache;->a(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/netease/nis/captcha/WebViewCache;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    return-object p0
.end method

.method public static getInstance()Lcom/netease/nis/captcha/WebViewCache;
    .locals 1

    sget-object v0, Lcom/netease/nis/captcha/WebViewCache$b;->a:Lcom/netease/nis/captcha/WebViewCache;

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .locals 2

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/netease/nis/captcha/CaptchaWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    const-string v1, "JSInterface"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getWebView(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/netease/nis/captcha/WebViewCache;->a(Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/content/MutableContextWrapper;

    invoke-virtual {v1, p1}, Landroid/content/MutableContextWrapper;->setBaseContext(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V

    return-object v0
.end method

.method public prepareWebView(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    new-instance v1, Lcom/netease/nis/captcha/WebViewCache$a;

    invoke-direct {v1, p0, p1}, Lcom/netease/nis/captcha/WebViewCache$a;-><init>(Lcom/netease/nis/captcha/WebViewCache;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    :cond_0
    return-void
.end method

.method public recycle(Lcom/netease/nis/captcha/CaptchaWebView;)V
    .locals 3

    const/4 v0, 0x2

    :try_start_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearHistory()V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->removeAllViews()V

    const-string v1, "about:blank"

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearFormData()V

    const-string v1, "JSInterface"

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    iget-object v1, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-lt v1, v0, :cond_1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v1, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-lt v1, v0, :cond_1

    :goto_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :goto_1
    return-void

    :goto_2
    iget-object v2, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-lt v2, v0, :cond_2

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :goto_3
    throw v1
.end method
