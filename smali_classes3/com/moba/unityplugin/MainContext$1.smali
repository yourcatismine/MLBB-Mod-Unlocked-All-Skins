.class Lcom/moba/unityplugin/MainContext$1;
.super Ljava/lang/Object;
.source "MainContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MainContext;->checkStartUnity(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MainContext;

.field final synthetic val$from:Ljava/lang/String;

.field final synthetic val$mainActivity:Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MainContext;Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MainContext$1;->this$0:Lcom/moba/unityplugin/MainContext;

    iput-object p2, p0, Lcom/moba/unityplugin/MainContext$1;->val$mainActivity:Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;

    iput-object p3, p0, Lcom/moba/unityplugin/MainContext$1;->val$from:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->this$0:Lcom/moba/unityplugin/MainContext;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MainContext;->-$$Nest$fputmCheckStartUnityHandler(Lcom/moba/unityplugin/MainContext;Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->this$0:Lcom/moba/unityplugin/MainContext;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MainContext;->-$$Nest$fputmCheckStartUnityRunnable(Lcom/moba/unityplugin/MainContext;Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->val$mainActivity:Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->GetBuddleTag(Landroid/app/Activity;)I

    move-result v0

    const/16 v1, 0x258

    const-string v2, "MainContext"

    const-string v3, "null"

    const-string v4, "checkStartUnity, from: "

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/MainContext$1;->val$from:Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v3, v1

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tag: MAIN_KILL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->this$0:Lcom/moba/unityplugin/MainContext;

    invoke-static {v0}, Lcom/moba/unityplugin/MainContext;->-$$Nest$mkillMe(Lcom/moba/unityplugin/MainContext;)V

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MainContext$1;->val$from:Ljava/lang/String;

    if-eqz v4, :cond_2

    move-object v3, v4

    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", tag: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xbb8

    if-ne v0, v3, :cond_3

    const-string v0, "UNITY_RESTART"

    goto :goto_0

    :cond_3
    const-string v0, "MAIN_START_UNITY"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->this$0:Lcom/moba/unityplugin/MainContext;

    invoke-static {v0}, Lcom/moba/unityplugin/MainContext;->-$$Nest$mfinishAndRemoveNoAvailableTasks(Lcom/moba/unityplugin/MainContext;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MainContext$1;->val$mainActivity:Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;

    const-class v1, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x190

    invoke-static {v0, v3, v1, v2}, Lcom/moba/unityplugin/Utile;->SendTag2ActivityWithIntent(Landroid/app/Activity;ILjava/lang/Class;Landroid/content/Intent;)V

    :goto_1
    return-void
.end method
