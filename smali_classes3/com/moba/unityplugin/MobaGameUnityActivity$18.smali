.class Lcom/moba/unityplugin/MobaGameUnityActivity$18;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->showErrorDialogAndReExtract(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$debugErrorMsg:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->val$debugErrorMsg:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/moba/unityplugin/ui/PromptDialog;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->setDialogType(I)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->setAnimationEnable(Z)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->val$debugErrorMsg:Ljava/lang/String;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "Unknown Error"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->setContentText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    sget v1, Lcom/moba/unityplugin/R$string;->button_ok:I

    new-instance v2, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$18;)V

    invoke-virtual {v0, v1, v2}, Lcom/moba/unityplugin/ui/PromptDialog;->setPositiveListener(ILcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ui/PromptDialog;->show()V

    return-void
.end method
