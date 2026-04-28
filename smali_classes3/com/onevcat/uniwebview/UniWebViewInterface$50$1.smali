.class Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;
.super Ljava/lang/Object;
.source "UniWebViewInterface.java"

# interfaces
.implements Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/UniWebViewInterface$50;->runWith(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

.field final synthetic val$dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/UniWebViewInterface$50;Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    iput-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->val$dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public GetDeviceInfo()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewInterface;->-$$Nest$sfgetdeviceInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public OnClose()V
    .locals 3

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;->val$name:Ljava/lang/String;

    const-string v1, "OnJavascript"

    const-string v2, "UniWebViewNative://OnClose"

    invoke-static {v0, v1, v2}, Lcom/onevcat/uniwebview/UniWebViewInterface;->-$$Nest$sm_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;->val$name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UniWebViewNative://OnPageResult?pageName="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&result="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnJavascript"

    invoke-static {v0, p2, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface;->-$$Nest$sm_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public OpenWeb(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;->val$name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UniWebViewNative://OnOpenWeb?url="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OnJavascript"

    invoke-static {v0, v2, v1}, Lcom/onevcat/uniwebview/UniWebViewInterface;->-$$Nest$sm_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->val$dialog:Lcom/onevcat/uniwebview/UniWebViewDialog;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public SetWebViewOrientation(I)V
    .locals 3

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;->this$0:Lcom/onevcat/uniwebview/UniWebViewInterface$50;

    iget-object v0, v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;->val$name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UniWebViewNative://SetWebViewOrientation?orientation="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "OnJavascript"

    invoke-static {v0, v1, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface;->-$$Nest$sm_sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
