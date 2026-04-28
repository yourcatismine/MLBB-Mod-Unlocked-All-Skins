.class public Lcom/moonton/Accountkit/KitUnityJavaScriptNative;
.super Ljava/lang/Object;
.source "KitUnityJavaScriptNative.java"


# instance fields
.field private m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;


# direct methods
.method public constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    return-void
.end method

.method static synthetic access$0(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)Lcom/moonton/Accountkit/KitWebDialog;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    return-object p0
.end method

.method static synthetic access$1(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    return-void
.end method


# virtual methods
.method public GetNativeLanguage()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->GetNativeLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public OnClose()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->GetGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnReceivedMessage"

    const-string v2, "UnityNative://OnClose"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;

    invoke-direct {v1, p0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;-><init>(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string p1, "otherparameters"

    const-string/jumbo v0, "username"

    const-string/jumbo v1, "usersession"

    const-string/jumbo v2, "userid"

    const-string/jumbo v3, "resultcode"

    const-string v4, "pagename"

    iget-object v5, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    if-eqz v5, :cond_6

    :try_start_0
    new-instance v5, Lorg/json/JSONTokener;

    invoke-direct {v5, p2}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, ""

    if-eqz v5, :cond_0

    :try_start_1
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v6

    :goto_1
    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    move-object v2, v6

    :goto_2
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    move-object v1, v6

    :goto_3
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_4
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "UnityNative://OnPageResult?pagename="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&resultcode="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&userid="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&usersession="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&username="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p2}, Lcom/moonton/Accountkit/KitWebDialog;->GetGameObjectName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "OnReceivedMessage"

    invoke-static {p2, v0, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    :cond_6
    :goto_4
    return-void
.end method

.method public OpenWeb(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {p1}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public SendErrorMessageToUnity(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->m_kKitWebDialog:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->GetGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnReceivedError"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
