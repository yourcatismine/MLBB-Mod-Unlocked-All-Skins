.class Lcom/moba/unityplugin/ui/PromptDialog$1;
.super Ljava/lang/Object;
.source "PromptDialog.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ui/PromptDialog;->initAnimListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ui/PromptDialog;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ui/PromptDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$1;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$1;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-static {p1}, Lcom/moba/unityplugin/ui/PromptDialog;->-$$Nest$fgetmDialogView(Lcom/moba/unityplugin/ui/PromptDialog;)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/moba/unityplugin/ui/PromptDialog$1$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/ui/PromptDialog$1$1;-><init>(Lcom/moba/unityplugin/ui/PromptDialog$1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
