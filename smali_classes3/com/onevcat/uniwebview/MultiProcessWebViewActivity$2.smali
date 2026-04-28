.class Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;
.super Ljava/lang/Object;
.source "MultiProcessWebViewActivity.java"

# interfaces
.implements Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;->this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public GetDeviceInfo()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public OnClose()V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;->this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->onBackPressed()V

    return-void
.end method

.method public OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public OpenWeb(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity$2;->this$0:Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;

    invoke-static {p1}, Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;->-$$Nest$fgetdialog(Lcom/onevcat/uniwebview/MultiProcessWebViewActivity;)Lcom/onevcat/uniwebview/UniWebViewDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public SetWebViewOrientation(I)V
    .locals 0

    return-void
.end method
