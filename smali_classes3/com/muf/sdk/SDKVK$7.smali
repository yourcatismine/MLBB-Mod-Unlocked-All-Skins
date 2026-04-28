.class Lcom/muf/sdk/SDKVK$7;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/SDKVK;->configDeveloperInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$17(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/VKTokenExpiredHandler;

    move-result-object v0

    invoke-static {v0}, Lcom/vk/api/sdk/VK;->addTokenExpiredHandler(Lcom/vk/api/sdk/VKTokenExpiredHandler;)V

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    iget-object v0, v0, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/vk/api/sdk/VK;->initialize(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v1}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v1

    const-string v2, "SDKVK"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "configDeveloperInfo, customInitialize, error: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    iget-object v1, v1, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/vk/api/sdk/VK;->initialize(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    iget-object v1, p0, Lcom/muf/sdk/SDKVK$7;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v1}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "configDeveloperInfo, initialize, error: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
