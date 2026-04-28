.class Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity$11;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/moba/unityplugin/ui/PromptDialog;)V
    .locals 1

    invoke-virtual {p1}, Lcom/moba/unityplugin/ui/PromptDialog;->dismiss()V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/ui/PromptDialog;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    iget-boolean p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->val$gotoStorageSettings:Z

    if-eqz p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.INTERNAL_STORAGE_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string/jumbo v0, "showNoSpaceError"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mrestart(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
