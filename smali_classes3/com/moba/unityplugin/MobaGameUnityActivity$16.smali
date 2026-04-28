.class Lcom/moba/unityplugin/MobaGameUnityActivity$16;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Lcom/moba/common/network/http/IAsyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginRequestIfCClass()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputStream(I)Ljava/io/OutputStream;
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkNativeLoginIfCClass, HttpWebRequest, getOutputStream, code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->reset()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/io/ByteArrayOutputStream;)V

    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    return-object p1
.end method

.method public onResult(Lcom/moba/common/network/http/IWebResponse;)V
    .locals 7

    const-string v0, "Code"

    const-string v1, ""

    const-string v2, "checkNativeLoginRequestIfCClass, HttpWebRequest, onResult, serverCode: "

    const-string v3, "checkNativeLoginRequestIfCClass, HttpWebRequest, onResult, serverResponse: "

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    const-string v5, "MobaGameUnityActivity"

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "checkNativeLoginRequestIfCClass, HttpWebRequest, onResult, webResponse: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, -0x1

    :try_start_0
    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;

    move-result-object v4

    if-eqz v4, :cond_7

    new-instance v4, Ljava/lang/String;

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-gez p1, :cond_2

    const-string v6, "-1"

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    :cond_2
    if-nez p1, :cond_5

    const-string v0, "Rand"

    const/4 v2, 0x0

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    const-string v0, "Switch"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    const-string v1, "2"

    goto :goto_0

    :cond_4
    const-string v0, "checkNativeLoginRequestIfCClass, HttpWebRequest, onResult, serverValue: "

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/io/ByteArrayOutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v1

    move-object v1, v4

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v1

    move-object v1, v4

    goto :goto_1

    :cond_7
    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, v1

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "checkNativeLoginRequestIfCClass, HttpWebRequest, onResult, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v2

    :goto_2
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$16;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v3, "onResult"

    invoke-static {v2, v3, v1, p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$monNativeLoginIfCClassServerReturn(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
