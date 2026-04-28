.class Lcom/moba/unityplugin/MobaGameUnityActivity$11;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$fShowTips:Ljava/lang/String;

.field final synthetic val$gotoStorageSettings:Z


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->val$fShowTips:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->val$gotoStorageSettings:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ui/PromptDialog;->dismiss()V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/ui/PromptDialog;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v1, Lcom/moba/unityplugin/ui/PromptDialog;

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v1, v2}, Lcom/moba/unityplugin/ui/PromptDialog;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/ui/PromptDialog;->setDialogType(I)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/ui/PromptDialog;->setAnimationEnable(Z)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->val$fShowTips:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/ui/PromptDialog;->setContentText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v1

    sget v2, Lcom/moba/unityplugin/R$string;->button_ok:I

    new-instance v3, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;

    invoke-direct {v3, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$11$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$11;)V

    invoke-virtual {v1, v2, v3}, Lcom/moba/unityplugin/ui/PromptDialog;->setPositiveListener(ILcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/ui/PromptDialog;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$11;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ui/PromptDialog;->show()V

    return-void
.end method
