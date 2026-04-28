.class Lcom/moba/unityplugin/login/LoginLogicImpl$5;
.super Ljava/lang/Object;
.source "LoginLogicImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginLogicImpl;->onFinish()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "LoginLogicImpl"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheShowLoginUI(Z)V

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/login/LogicDataProvider;->cleanShowPopupEvent()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onFinish, unregisterActivityLifecycleCallbacks, Exception:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v2}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v2}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/login/LoginUI;->onFinish()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onFinish, Exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "onFinish, find all unclosed fragments(dialog) and close .."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v2}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginLogicImpl;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    :goto_2
    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v3}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetfragments(Lcom/moba/unityplugin/login/LoginLogicImpl;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v3}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetfragments(Lcom/moba/unityplugin/login/LoginLogicImpl;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v4

    invoke-virtual {v2, v3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v5}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/FragmentTransaction;->commit()I

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onFinish, remove unclosed fragment "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception v4

    :try_start_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onFinish, remove fragment"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Exception: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl$5;->this$0:Lcom/moba/unityplugin/login/LoginLogicImpl;

    invoke-static {v1}, Lcom/moba/unityplugin/login/LoginLogicImpl;->-$$Nest$fgetfragments(Lcom/moba/unityplugin/login/LoginLogicImpl;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_4

    :catch_3
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onFinish, remove all fragment, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_4
    return-void
.end method
