.class Lcom/vivo/VAPT/VaptImpl$1;
.super Ljava/lang/Object;
.source "VaptImpl.java"

# interfaces
.implements Lcom/vivo/vturbo/CallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/VAPT/VaptImpl;->registerVaptCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallBack(ILandroid/os/Bundle;)V
    .locals 2

    const-string/jumbo v0, "value"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$000()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,FLAG_CALLBACK_VAPT:8 valueStr = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$200()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$300()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$000()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,FLAG_CALLBACK_VAPT:2 valueStr = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$200()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->access$400()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
