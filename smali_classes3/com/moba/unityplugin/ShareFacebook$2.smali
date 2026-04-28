.class Lcom/moba/unityplugin/ShareFacebook$2;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Lcom/facebook/FacebookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/ShareFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/facebook/FacebookCallback<",
        "Lcom/facebook/login/LoginResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configDeveloperInfo.FacebookCallback, onCancel, loginType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v1, 0x1

    const-string/jumbo v2, "user canceld"

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/facebook/AccessToken;->setCurrentAccessToken(Lcom/facebook/AccessToken;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {v0, v2}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginFailed(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    const-string v1, "Cancel"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookShareFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    invoke-static {v0, v2}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .locals 4

    :try_start_0
    invoke-virtual {p1}, Lcom/facebook/FacebookException;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "Unkhown Error"

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, ", error: "

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "configDeveloperInfo.FacebookCallback, onError, loginType: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ShareFacebook"

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v2, 0x1

    const-string v3, "FacebookCallback<LoginResult>, onError, loginType: "

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/facebook/AccessToken;->setCurrentAccessToken(Lcom/facebook/AccessToken;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v3}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginFailed(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v3}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookShareFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lcom/moba/unityplugin/FacebookManager;->onCreateLiveCallback(ZLjava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public onSuccess(Lcom/facebook/login/LoginResult;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "configDeveloperInfo.FacebookCallback, onSuccess, loginType: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareFacebook"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/facebook/Profile;->fetchProfileForCurrentAccessToken()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mshareContent(Lcom/moba/unityplugin/ShareFacebook;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$2;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mcreateLiveEvent(Lcom/moba/unityplugin/ShareFacebook;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/facebook/login/LoginResult;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ShareFacebook$2;->onSuccess(Lcom/facebook/login/LoginResult;)V

    return-void
.end method
