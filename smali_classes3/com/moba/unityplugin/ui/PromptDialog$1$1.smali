.class Lcom/moba/unityplugin/ui/PromptDialog$1$1;
.super Ljava/lang/Object;
.source "PromptDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ui/PromptDialog$1;->onAnimationEnd(Landroid/view/animation/Animation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/ui/PromptDialog$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ui/PromptDialog$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$1$1;->this$1:Lcom/moba/unityplugin/ui/PromptDialog$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog$1$1;->this$1:Lcom/moba/unityplugin/ui/PromptDialog$1;

    iget-object v0, v0, Lcom/moba/unityplugin/ui/PromptDialog$1;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-static {v0}, Lcom/moba/unityplugin/ui/PromptDialog;->-$$Nest$mcallDismiss(Lcom/moba/unityplugin/ui/PromptDialog;)V

    return-void
.end method
