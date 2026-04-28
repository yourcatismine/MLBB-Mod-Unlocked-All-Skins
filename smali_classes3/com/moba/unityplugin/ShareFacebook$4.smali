.class Lcom/moba/unityplugin/ShareFacebook$4;
.super Lcom/facebook/AccessTokenTracker;
.source "ShareFacebook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareFacebook;->login()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Lcom/facebook/AccessTokenTracker;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCurrentAccessTokenChanged(Lcom/facebook/AccessToken;Lcom/facebook/AccessToken;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    const-string v0, "ShareFacebook"

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "login, onCurrentAccessTokenChanged, loginType: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "login, onCurrentAccessTokenChanged, currentAccessToken: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/facebook/AccessToken;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {p2}, Lcom/facebook/AccessToken;->setCurrentAccessToken(Lcom/facebook/AccessToken;)V

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {p1}, Lcom/moba/unityplugin/ShareFacebook;->getUserInformation()V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mshareContent(Lcom/moba/unityplugin/ShareFacebook;)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmCurrentLoginType(Lcom/moba/unityplugin/ShareFacebook;)I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_6

    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$mcreateLiveEvent(Lcom/moba/unityplugin/ShareFacebook;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "login, onCurrentAccessTokenChanged, currentAccessToken is null"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$4;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {p1}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    :cond_6
    :goto_0
    return-void
.end method
