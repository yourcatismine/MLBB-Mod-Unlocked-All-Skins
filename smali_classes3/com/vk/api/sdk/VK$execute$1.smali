.class final Lcom/vk/api/sdk/VK$execute$1;
.super Ljava/lang/Object;
.source "VK.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vk/api/sdk/VK;->execute(Lcom/vk/api/sdk/internal/ApiCommand;Lcom/vk/api/sdk/VKApiCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $callback:Lcom/vk/api/sdk/VKApiCallback;

.field final synthetic $request:Lcom/vk/api/sdk/internal/ApiCommand;


# direct methods
.method constructor <init>(Lcom/vk/api/sdk/internal/ApiCommand;Lcom/vk/api/sdk/VKApiCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/vk/api/sdk/VK$execute$1;->$request:Lcom/vk/api/sdk/internal/ApiCommand;

    iput-object p2, p0, Lcom/vk/api/sdk/VK$execute$1;->$callback:Lcom/vk/api/sdk/VKApiCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x2

    const-wide/16 v2, 0x0

    :try_start_0
    iget-object v4, p0, Lcom/vk/api/sdk/VK$execute$1;->$request:Lcom/vk/api/sdk/internal/ApiCommand;

    invoke-static {v4}, Lcom/vk/api/sdk/VK;->executeSync(Lcom/vk/api/sdk/internal/ApiCommand;)Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Lcom/vk/api/sdk/VK$execute$1$1;

    invoke-direct {v5, p0, v4}, Lcom/vk/api/sdk/VK$execute$1$1;-><init>(Lcom/vk/api/sdk/VK$execute$1;Ljava/lang/Object;)V

    check-cast v5, Ljava/lang/Runnable;

    invoke-static {v5, v2, v3, v1, v0}, Lcom/vk/api/sdk/VKScheduler;->runOnMainThread$default(Ljava/lang/Runnable;JILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    new-instance v5, Lcom/vk/api/sdk/VK$execute$1$2;

    invoke-direct {v5, p0, v4}, Lcom/vk/api/sdk/VK$execute$1$2;-><init>(Lcom/vk/api/sdk/VK$execute$1;Ljava/lang/Exception;)V

    check-cast v5, Ljava/lang/Runnable;

    invoke-static {v5, v2, v3, v1, v0}, Lcom/vk/api/sdk/VKScheduler;->runOnMainThread$default(Ljava/lang/Runnable;JILjava/lang/Object;)V

    :goto_0
    return-void
.end method
