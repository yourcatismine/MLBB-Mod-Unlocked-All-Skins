.class interface abstract Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;
.super Ljava/lang/Object;
.source "UniJavascriptInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/onevcat/uniwebview/UniJavascriptInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "JavascriptListener"
.end annotation


# virtual methods
.method public abstract GetDeviceInfo()Ljava/lang/String;
.end method

.method public abstract OnClose()V
.end method

.method public abstract OnPageResult(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract OpenWeb(Ljava/lang/String;)V
.end method

.method public abstract SetWebViewOrientation(I)V
.end method
