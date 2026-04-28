.class Lcom/muf/sdk/SDKVK$11;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/SDKVK;->VKGetFriendList()V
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

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$11;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    new-instance v0, Lcom/vk/api/sdk/requests/VKRequest;

    const-string v1, "friends.get"

    const-string v2, "5.131"

    invoke-direct {v0, v1, v2}, Lcom/vk/api/sdk/requests/VKRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "fields"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2}, Lcom/vk/api/sdk/requests/VKRequest;->addParam(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/requests/VKRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/muf/sdk/SDKVK$11;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v1}, Lcom/muf/sdk/SDKVK;->access$21(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKApiCallback;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/vk/api/sdk/VK;->execute(Lcom/vk/api/sdk/internal/ApiCommand;Lcom/vk/api/sdk/VKApiCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/muf/sdk/SDKVK$11;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v1}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VKGetFriendList, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKVK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method
