.class Lcom/muf/sdk/SDKVK$1;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Lcom/vk/api/sdk/auth/VKAuthCallback;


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

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$1;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLogin(Lcom/vk/api/sdk/auth/VKAccessToken;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$1;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mVKAuthCallback, onLogin, accessToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKVK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$1;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$1(Lcom/muf/sdk/SDKVK;Lcom/vk/api/sdk/auth/VKAccessToken;)V

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$1;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$2(Lcom/muf/sdk/SDKVK;)V

    :cond_1
    return-void
.end method

.method public onLoginFailed(I)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$1;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mVKAuthCallback, onLoginFailed , errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SDKVK"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
