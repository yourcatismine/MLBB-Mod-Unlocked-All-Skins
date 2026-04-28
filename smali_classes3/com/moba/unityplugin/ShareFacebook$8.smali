.class Lcom/moba/unityplugin/ShareFacebook$8;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareFacebook;->doGraphRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;

.field final synthetic val$action:Ljava/lang/String;

.field final synthetic val$bundleParams:Ljava/util/HashMap;

.field final synthetic val$httpMethod:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$8;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$httpMethod:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$action:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$bundleParams:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/16 v0, 0x3ff

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$httpMethod:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$action:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$8;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    const-string v2, "accesstoken is null"

    invoke-static {v1, v0, v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mgraphRequestFailed(Lcom/moba/unityplugin/ShareFacebook;ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$8;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$httpMethod:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$action:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/ShareFacebook$8;->val$bundleParams:Ljava/util/HashMap;

    invoke-virtual {v2, v3, v4, v5, v1}, Lcom/moba/unityplugin/ShareFacebook;->doGraphRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lcom/facebook/AccessToken;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$8;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    const-string v2, "parameter is error"

    invoke-static {v1, v0, v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mgraphRequestFailed(Lcom/moba/unityplugin/ShareFacebook;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$8;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mgraphRequestFailed(Lcom/moba/unityplugin/ShareFacebook;ILjava/lang/String;)V

    :goto_0
    return-void
.end method
