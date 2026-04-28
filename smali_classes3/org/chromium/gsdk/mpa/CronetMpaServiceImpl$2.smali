.class Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;
.super Ljava/lang/Object;
.source "CronetMpaServiceImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;


# direct methods
.method constructor <init>(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)V
    .locals 0

    iput-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;->this$0:Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;->this$0:Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    invoke-static {v1}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->access$100(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;->this$0:Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    invoke-static {v1}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->access$100(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

    move-result-object v1

    invoke-interface {v1, p1, p2, p3}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;->onFinish(ZLjava/lang/String;Ljava/lang/String;)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
