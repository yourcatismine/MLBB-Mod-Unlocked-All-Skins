.class Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$18;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity$18;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/moba/unityplugin/ui/PromptDialog;)V
    .locals 1

    invoke-virtual {p1}, Lcom/moba/unityplugin/ui/PromptDialog;->dismiss()V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$18;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$18;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->val$tag:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$18$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$18;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;->val$tag:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mrestart(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    return-void
.end method
