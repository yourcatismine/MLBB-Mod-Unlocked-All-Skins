.class Lcom/moba/unityplugin/ShareFacebook$9;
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

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$9;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 4

    const/4 v0, -0x1

    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$9;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v1

    const-string v2, "graphRequestResult"

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getRawResponse()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$9;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getRawResponse()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mgraphRequestSuccess(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v1

    invoke-virtual {v1}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v1

    invoke-virtual {v1}, Lcom/facebook/FacebookRequestError;->getErrorMessage()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object p1

    invoke-virtual {p1}, Lcom/facebook/FacebookRequestError;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, "Unkhown Error"

    :goto_0
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$9;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v1, v0, p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mgraphRequestFailed(Lcom/moba/unityplugin/ShareFacebook;ILjava/lang/String;)V

    return-void
.end method
