.class Lcom/muf/sdk/SDKVK$2;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Lcom/vk/api/sdk/VKTokenExpiredHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/SDKVK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/SDKVK;


# direct methods
.method constructor <init>(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTokenExpired()V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SDKVK"

    const-string v1, "mVkAccessTokenTracker, onTokenExpired, newToken is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$5(Lcom/muf/sdk/SDKVK;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$2;->this$0:Lcom/muf/sdk/SDKVK;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/muf/sdk/SDKVK;->access$6(Lcom/muf/sdk/SDKVK;Z)V

    return-void
.end method
