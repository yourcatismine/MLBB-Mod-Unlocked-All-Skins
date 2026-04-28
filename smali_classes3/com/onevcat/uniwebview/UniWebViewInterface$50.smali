.class Lcom/onevcat/uniwebview/UniWebViewInterface$50;
.super Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;
.source "UniWebViewInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/uniwebview/UniWebViewInterface;->addJavascriptInterface(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewInterface$50;->val$name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$DialogRunnable;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method runWith(Lcom/onevcat/uniwebview/UniWebViewDialog;)V
    .locals 1

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;

    invoke-direct {v0, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewInterface$50$1;-><init>(Lcom/onevcat/uniwebview/UniWebViewInterface$50;Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {p1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addJavascriptInterface(Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V

    return-void
.end method
