.class Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;
.super Ljava/lang/Object;
.source "UniWebViewFileChooserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

.field final synthetic val$data:Landroid/content/Intent;

.field final synthetic val$requestCode:I

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;IILandroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    iput p2, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$requestCode:I

    iput p3, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$resultCode:I

    iput-object p4, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$data:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$requestCode:I

    const v1, 0x1258e43

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$resultCode:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->-$$Nest$fgetchromeClient(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;)Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->-$$Nest$fgetchromeClient(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;)Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    move-result-object v0

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->val$data:Landroid/content/Intent;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->receivedFileValue(Landroid/content/Intent;Z)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->-$$Nest$fgetchromeClient(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;)Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->-$$Nest$fgetchromeClient(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;)Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->receivedFileValue(Landroid/content/Intent;Z)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->finish()V

    return-void
.end method
