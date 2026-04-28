.class Lcom/moba/unityplugin/AndroidUtileImpl$2;
.super Ljava/lang/Object;
.source "AndroidUtileImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AndroidUtileImpl;->ReStart(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "MobaGame-AndroidUtileImpl"

    const-string v1, "ReStart, killProcess, pid: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "ReStart..."

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/moba/unityplugin/AndroidUtileImpl;->-$$Nest$smIsSingleProcess(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    const-class v3, Lcom/moba/unityplugin/MobaGameRestartActivity;

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lcom/moba/unityplugin/Utile;->SendTag2Activity(Landroid/app/Activity;ILjava/lang/Class;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    const-class v2, Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;

    const/16 v3, 0xbb8

    invoke-static {v1, v3, v2}, Lcom/moba/unityplugin/Utile;->SendTag2Activity(Landroid/app/Activity;ILjava/lang/Class;)V

    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtileImpl$2;->val$activity:Landroid/app/Activity;

    const-class v2, Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/16 v3, 0x1770

    invoke-static {v1, v3, v2}, Lcom/moba/unityplugin/Utile;->SendTag2Activity(Landroid/app/Activity;ILjava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ReStart, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
