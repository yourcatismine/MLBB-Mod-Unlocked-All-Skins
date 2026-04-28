.class Lcom/moba/unityplugin/AppIconSwitcher$1;
.super Ljava/lang/Object;
.source "AppIconSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AppIconSwitcher;->SetIcon(Landroid/app/Activity;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$timeSec:J


# direct methods
.method constructor <init>(Ljava/lang/String;JLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$name:Ljava/lang/String;

    iput-wide p2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$timeSec:J

    iput-object p4, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "moba_appicon_req_code"

    const-string v1, "AppIconSwitcher"

    const-string v2, "SetIcon, iconId:"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " time:"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$timeSec:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smstopPendingTask(Landroid/app/Activity;)V

    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smstopTearDownTask(Landroid/app/Activity;)V

    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    const-string v3, "moba_appicon_pending_rc"

    const-string v4, "1"

    invoke-static {v2, v3, v4}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$timeSec:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v4, 0x0

    const-string v6, "name"

    cmp-long v7, v2, v4

    if-nez v7, :cond_1

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-static {v2, v0}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smhandleIconUpdate(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :cond_1
    iget-object v2, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    const-string v3, "alarm"

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager;

    iget-wide v3, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$timeSec:J

    const-wide/16 v7, 0x3e8

    mul-long v3, v3, v7

    iget-object v5, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Landroid/content/Intent;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".aisbr"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$name:Ljava/lang/String;

    invoke-virtual {v7, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-class v6, Lcom/moba/unityplugin/AppIconSwitcher$AppIconSwitcherBroadcastReceiver;

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v5, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    const/4 v8, 0x0

    if-lt v5, v6, :cond_2

    const/high16 v5, 0x4000000

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    iget-object v6, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    const-string v9, "381"

    invoke-static {v6, v0, v9}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const/16 v9, 0x3e8

    if-le v6, v9, :cond_3

    const/16 v6, 0x17d

    :cond_3
    iget-object v9, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v0, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/AppIconSwitcher$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0, v6, v7, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v2, v8, v3, v4, v0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SetIcon, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return-void
.end method
