.class Lcom/onevcat/uniwebview/UniJavascriptInterface$1;
.super Ljava/lang/Object;
.source "UniJavascriptInterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/UniJavascriptInterface;->OnClose()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/onevcat/uniwebview/UniJavascriptInterface;


# direct methods
.method constructor <init>(Lcom/onevcat/uniwebview/UniJavascriptInterface;)V
    .locals 0

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;->this$0:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;->this$0:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniJavascriptInterface;->-$$Nest$fgetmJavascriptListener(Lcom/onevcat/uniwebview/UniJavascriptInterface;)Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;->this$0:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    invoke-static {v0}, Lcom/onevcat/uniwebview/UniJavascriptInterface;->-$$Nest$fgetmJavascriptListener(Lcom/onevcat/uniwebview/UniJavascriptInterface;)Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;->OnClose()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniJavascriptInterface$1;->this$0:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/onevcat/uniwebview/UniJavascriptInterface;->-$$Nest$fputmJavascriptListener(Lcom/onevcat/uniwebview/UniJavascriptInterface;Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
