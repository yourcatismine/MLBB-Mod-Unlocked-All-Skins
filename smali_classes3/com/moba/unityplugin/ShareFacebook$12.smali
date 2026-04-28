.class Lcom/moba/unityplugin/ShareFacebook$12;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/ShareFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 5

    const-string v0, ", error: "

    const-string/jumbo v1, "shareSilence, onCompleted, loginType: "

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookShareSuccess(Lcom/moba/unityplugin/ShareFacebook;)V

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v4}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object p1

    invoke-virtual {p1}, Lcom/facebook/FacebookRequestError;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookShareFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v3}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShareFacebook"

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$12;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mFacebookShareFailed(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
