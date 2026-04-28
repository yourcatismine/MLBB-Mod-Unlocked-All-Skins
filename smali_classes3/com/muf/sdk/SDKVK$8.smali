.class Lcom/muf/sdk/SDKVK$8;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/SDKVK;->login()V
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

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$8;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "SDKVK"

    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/SDKVK$8;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v1}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "login"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Lcom/muf/sdk/SDKVK$8;->this$0:Lcom/muf/sdk/SDKVK;

    iget-object v1, v1, Lcom/muf/sdk/SDKVK;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-static {}, Lcom/muf/sdk/SDKVK;->access$18()[Lcom/vk/api/sdk/auth/VKScope;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/vk/api/sdk/VK;->login(Landroid/app/Activity;Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$8;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "login, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
