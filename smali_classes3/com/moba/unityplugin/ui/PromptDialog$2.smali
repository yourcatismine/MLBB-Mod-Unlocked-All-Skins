.class Lcom/moba/unityplugin/ui/PromptDialog$2;
.super Ljava/lang/Object;
.source "PromptDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ui/PromptDialog;->initListener()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$2;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$2;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-static {p1}, Lcom/moba/unityplugin/ui/PromptDialog;->-$$Nest$fgetmOnPositiveListener(Lcom/moba/unityplugin/ui/PromptDialog;)Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog$2;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-static {p1}, Lcom/moba/unityplugin/ui/PromptDialog;->-$$Nest$fgetmOnPositiveListener(Lcom/moba/unityplugin/ui/PromptDialog;)Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;

    move-result-object p1

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog$2;->this$0:Lcom/moba/unityplugin/ui/PromptDialog;

    invoke-interface {p1, v0}, Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;->onClick(Lcom/moba/unityplugin/ui/PromptDialog;)V

    :cond_0
    return-void
.end method
