.class Lcom/moba/unityplugin/login/LoginLogicImpl$1;
.super Ljava/lang/Object;
.source "LoginLogicImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginLogicImpl;->onStart()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$1;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginLogicImpl"

    if-eqz v0, :cond_0

    const-string v0, "onStart 1"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$1;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    new-instance v2, Lcom/moba/unityplugin/login/LoginUI;

    invoke-direct {v2}, Lcom/moba/unityplugin/login/LoginUI;-><init>()V

    invoke-static {v0, v2}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fputloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;Lcom/moba/unityplugin/login/LoginUI;)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$1;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v0}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$1;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v2}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginLogicImpl;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/moba/unityplugin/login/LoginUI;->showLoading(Landroid/app/Activity;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "onStart 2"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStart Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
