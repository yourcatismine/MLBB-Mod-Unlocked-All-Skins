.class Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierAutoDetect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;


# direct methods
.method constructor <init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->access$200(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->access$900(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->access$902(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;Z)Z

    return-void

    :cond_1
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->access$300(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    return-void
.end method
