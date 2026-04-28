.class Lcom/moba/unityplugin/ShareFacebook$15;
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
        "Lcom/facebook/share/widget/AppInviteDialog$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$15;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ShareFacebook"

    const-string v1, "AskHelp, onCancel"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$15;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    const-string v1, "Cancel"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookAskHelpFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .locals 2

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

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AskHelp, onError, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareFacebook$15;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v0, p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookAskHelpFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lcom/facebook/share/widget/AppInviteDialog$Result;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AskHelp, onSuccess, result: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareFacebook"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$15;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookAskHelpSuccess(Lcom/moba/unityplugin/ShareFacebook;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/facebook/share/widget/AppInviteDialog$Result;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ShareFacebook$15;->onSuccess(Lcom/facebook/share/widget/AppInviteDialog$Result;)V

    return-void
.end method
