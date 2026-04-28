.class public Lcom/onevcat/uniwebview/UniWebViewManager;
.super Ljava/lang/Object;
.source "UniWebViewManager.java"


# static fields
.field private static instance:Lcom/onevcat/uniwebview/UniWebViewManager;


# instance fields
.field private _showingWebViewDialogs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/onevcat/uniwebview/UniWebViewDialog;",
            ">;"
        }
    .end annotation
.end field

.field private _webViewDialogDic:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/onevcat/uniwebview/UniWebViewDialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;
    .locals 1

    sget-object v0, Lcom/onevcat/uniwebview/UniWebViewManager;->instance:Lcom/onevcat/uniwebview/UniWebViewManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewManager;

    invoke-direct {v0}, Lcom/onevcat/uniwebview/UniWebViewManager;-><init>()V

    sput-object v0, Lcom/onevcat/uniwebview/UniWebViewManager;->instance:Lcom/onevcat/uniwebview/UniWebViewManager;

    :cond_0
    sget-object v0, Lcom/onevcat/uniwebview/UniWebViewManager;->instance:Lcom/onevcat/uniwebview/UniWebViewManager;

    return-object v0
.end method

.method private layzyCreateShowingWebViewDialogs()V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    :cond_0
    return-void
.end method

.method private layzyCreateWebViewDialogDic()V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    :cond_0
    return-void
.end method


# virtual methods
.method addShowingDialog(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 1

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->layzyCreateShowingWebViewDialogs()V

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method allDialogs()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/onevcat/uniwebview/UniWebViewDialog;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getUniWebViewDialog(Ljava/lang/String;)Lcom/onevcat/uniwebview/UniWebViewDialog;
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/onevcat/uniwebview/UniWebViewDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, p1

    :catchall_0
    return-object v1
.end method

.method public getUniWebViewDialogName(Lcom/onevcat/uniwebview/UniWebViewDialog;)Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, p1

    :catchall_0
    :cond_2
    return-object v1
.end method

.method handleTouchEvent(Lcom/onevcat/uniwebview/UniWebViewDialog;Landroid/app/Activity;Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->allDialogs()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "UniWebViewManager, handleTouchEvent, Throwable: "

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/onevcat/uniwebview/UniWebViewDialog;

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    if-eq v4, p1, :cond_0

    :try_start_0
    invoke-virtual {v4}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebView()Lcom/onevcat/uniwebview/UniWebView;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/onevcat/uniwebview/UniWebView;->requestFocus()Z

    :cond_2
    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/onevcat/uniwebview/UniWebViewDialog;->touchFromAnotherDialog:Z

    invoke-virtual {v4, p3}, Lcom/onevcat/uniwebview/UniWebViewDialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v6

    if-nez v6, :cond_4

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v3, 0x1

    :goto_2
    iput-boolean v2, v4, Lcom/onevcat/uniwebview/UniWebViewDialog;->touchFromAnotherDialog:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :cond_6
    if-nez v3, :cond_7

    :try_start_1
    invoke-virtual {p2, p3}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :cond_7
    :goto_3
    return v2
.end method

.method removeShowingDialog(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_showingWebViewDialogs:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method removeUniWebView(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method setUniWebView(Ljava/lang/String;Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 1

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->layzyCreateWebViewDialogDic()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewManager;->_webViewDialogDic:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
