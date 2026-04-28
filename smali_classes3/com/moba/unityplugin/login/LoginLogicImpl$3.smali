.class Lcom/moba/unityplugin/login/LoginLogicImpl$3;
.super Ljava/lang/Object;
.source "LoginLogicImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginLogicImpl;->showNetConnectState(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$3;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "LoginLogicImpl"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "showNetConnectState 2"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$3;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v1}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$3;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v1}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LoginUI;->showNetConnectState()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showNetConnectState, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string/jumbo v1, "showNetConnectState 3"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method
