.class Lcom/moba/unityplugin/AppIconSwitcher$3;
.super Ljava/lang/Object;
.source "AppIconSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AppIconSwitcher;->resetIconInternal(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "AppIconSwitcher"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smstopPendingTask(Landroid/app/Activity;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smgetBigVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smgetCNByName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x1

    :goto_0
    const/4 v5, 0x6

    if-ge v2, v5, :cond_3

    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    invoke-static {v6, v5}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smcheckComponentNameExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    iget-object v6, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    invoke-static {v6, v5}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smgetCNByName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v3, v5, v6, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_3
    :goto_1
    :try_start_2
    iget-object v1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    const-string v2, "moba_appicon_req_code"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    const-string v2, "moba_appicon_pending_rc"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    const-string v2, "moba_appicon_pre_name"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/AppIconSwitcher$3;->val$context:Landroid/content/Context;

    const-string v2, "moba_appicon_curr_name"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "ResetIcon success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ResetIcon, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method
