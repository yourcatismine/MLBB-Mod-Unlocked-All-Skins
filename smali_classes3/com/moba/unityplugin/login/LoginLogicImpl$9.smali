.class Lcom/moba/unityplugin/login/LoginLogicImpl$9;
.super Ljava/lang/Object;
.source "LoginLogicImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginLogicImpl;->showProgressBar(Z)V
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

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$9;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$9;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v0}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$9;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v0}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LoginUI;->showProgressBar()V

    return-void
.end method
