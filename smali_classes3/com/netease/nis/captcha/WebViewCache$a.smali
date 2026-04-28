.class Lcom/netease/nis/captcha/WebViewCache$a;
.super Ljava/lang/Object;
.source "WebViewCache.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/WebViewCache;->prepareWebView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/netease/nis/captcha/WebViewCache;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/WebViewCache;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/WebViewCache$a;->b:Lcom/netease/nis/captcha/WebViewCache;

    iput-object p2, p0, Lcom/netease/nis/captcha/WebViewCache$a;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public queueIdle()Z
    .locals 4

    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache$a;->b:Lcom/netease/nis/captcha/WebViewCache;

    invoke-static {v0}, Lcom/netease/nis/captcha/WebViewCache;->a(Lcom/netease/nis/captcha/WebViewCache;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/WebViewCache$a;->b:Lcom/netease/nis/captcha/WebViewCache;

    invoke-static {v0}, Lcom/netease/nis/captcha/WebViewCache;->a(Lcom/netease/nis/captcha/WebViewCache;)Ljava/util/LinkedList;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/WebViewCache$a;->b:Lcom/netease/nis/captcha/WebViewCache;

    new-instance v2, Landroid/content/MutableContextWrapper;

    iget-object v3, p0, Lcom/netease/nis/captcha/WebViewCache$a;->a:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/content/MutableContextWrapper;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lcom/netease/nis/captcha/WebViewCache;->a(Lcom/netease/nis/captcha/WebViewCache;Landroid/content/Context;)Lcom/netease/nis/captcha/CaptchaWebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
