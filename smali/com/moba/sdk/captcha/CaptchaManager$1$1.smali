.class Lcom/moba/sdk/captcha/CaptchaManager$1$1;
.super Lcom/moba/sdk/captcha/ICallbackInterface$Stub;
.source "CaptchaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/sdk/captcha/CaptchaManager$1;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;


# direct methods
.method constructor <init>(Lcom/moba/sdk/captcha/CaptchaManager$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-direct {p0}, Lcom/moba/sdk/captcha/ICallbackInterface$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptchaShow()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/netease/nis/captcha/CaptchaListener;->onCaptchaShow()V

    :cond_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$1(Lcom/moba/sdk/captcha/CaptchaManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/sdk/captcha/CaptchaManager;->access$7()V

    :cond_1
    return-void
.end method

.method public onClose(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {}, Lcom/netease/nis/captcha/Captcha$CloseType;->values()[Lcom/netease/nis/captcha/Captcha$CloseType;

    move-result-object v0

    aget-object v0, v0, p1

    sget-object v1, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onClose: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/netease/nis/captcha/CaptchaListener;->onClose(Lcom/netease/nis/captcha/Captcha$CloseType;)V

    :cond_0
    iget-object v1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/sdk/captcha/CaptchaManager;->access$1(Lcom/moba/sdk/captcha/CaptchaManager;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/moba/sdk/captcha/CaptchaManager;->access$5(I)V

    :cond_1
    sget-object p1, Lcom/netease/nis/captcha/Captcha$CloseType;->VERIFY_SUCCESS_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    const/4 v1, 0x1

    if-eq v0, p1, :cond_3

    sget-object p1, Lcom/netease/nis/captcha/Captcha$CloseType;->USER_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    if-ne v0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iget-object v2, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v2}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v2

    invoke-static {v2}, Lcom/moba/sdk/captcha/CaptchaManager;->access$6(Lcom/moba/sdk/captcha/CaptchaManager;)I

    move-result v2

    const/16 v3, -0x3e8

    if-eq v2, v3, :cond_5

    sget-object v2, Lcom/netease/nis/captcha/Captcha$CloseType;->TIP_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    if-ne v0, v2, :cond_4

    goto :goto_2

    :cond_4
    move v1, p1

    :goto_2
    iget-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {p1}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object p1

    invoke-static {p1, v3}, Lcom/moba/sdk/captcha/CaptchaManager;->access$4(Lcom/moba/sdk/captcha/CaptchaManager;I)V

    move p1, v1

    :cond_5
    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {p1}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moba/sdk/captcha/CaptchaManager;->unbindService()V

    :cond_6
    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget-object v0, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onError: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/netease/nis/captcha/CaptchaListener;->onError(ILjava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$1(Lcom/moba/sdk/captcha/CaptchaManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1, p2}, Lcom/moba/sdk/captcha/CaptchaManager;->access$3(ILjava/lang/String;)V

    :cond_1
    iget-object p2, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {p2}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/moba/sdk/captcha/CaptchaManager;->access$4(Lcom/moba/sdk/captcha/CaptchaManager;I)V

    return-void
.end method

.method public onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget-object v0, Lcom/moba/sdk/captcha/CaptchaManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onValidate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$0(Lcom/moba/sdk/captcha/CaptchaManager;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/netease/nis/captcha/CaptchaListener;->onValidate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/sdk/captcha/CaptchaManager$1$1;->this$1:Lcom/moba/sdk/captcha/CaptchaManager$1;

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager$1;->access$0(Lcom/moba/sdk/captcha/CaptchaManager$1;)Lcom/moba/sdk/captcha/CaptchaManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/sdk/captcha/CaptchaManager;->access$1(Lcom/moba/sdk/captcha/CaptchaManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1, p2, p3}, Lcom/moba/sdk/captcha/CaptchaManager;->access$2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
