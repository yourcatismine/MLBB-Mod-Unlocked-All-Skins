.class Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;
.super Ljava/lang/Object;
.source "CronetMnaServiceImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;


# direct methods
.method constructor <init>(Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;)V
    .locals 0

    iput-object p1, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;->this$0:Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished(ZLjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;->this$0:Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;

    invoke-static {v0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->access$000(Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;->this$0:Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;

    invoke-static {v0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->access$000(Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    :cond_0
    return-void
.end method
