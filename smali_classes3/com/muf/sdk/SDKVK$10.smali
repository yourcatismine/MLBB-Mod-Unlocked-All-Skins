.class Lcom/muf/sdk/SDKVK$10;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/SDKVK;->Share(Ljava/util/HashMap;)V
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

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string/jumbo v0, "url"

    const-string v1, "SDKVK"

    :try_start_0
    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v2

    invoke-virtual {v2}, Lcom/vk/api/sdk/auth/VKAccessToken;->getUserId()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v7, v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v7, 0x0

    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v3}, Lcom/muf/sdk/SDKVK;->access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Share, error1: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    move-object v5, v0

    :try_start_3
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "description"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$4(Lcom/muf/sdk/SDKVK;)Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "link"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    new-instance v0, Lcom/muf/sdk/VKWallPostCommand;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcom/muf/sdk/VKWallPostCommand;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;IZZ)V

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$20(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKApiCallback;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/vk/api/sdk/VK;->execute(Lcom/vk/api/sdk/internal/ApiCommand;Lcom/vk/api/sdk/VKApiCallback;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_4
    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Share, show, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$10;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Share, error2: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_2
    return-void
.end method
