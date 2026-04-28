.class Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;
.super Ljava/lang/Object;
.source "GameSdkMpaServiceImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->onSetAccAddressFinish(ZLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;

.field final synthetic val$context:Ljava/lang/String;

.field final synthetic val$extraMsg:Ljava/lang/String;

.field final synthetic val$isSuccess:Z


# direct methods
.method constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;

    iput-boolean p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$isSuccess:Z

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$extraMsg:Ljava/lang/String;

    iput-object p4, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$context:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;

    invoke-static {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->access$200(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;)Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;

    invoke-static {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->access$200(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;)Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$isSuccess:Z

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$extraMsg:Ljava/lang/String;

    iget-object v3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;->val$context:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;->onFinish(ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->access$100()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "Exception in callback: "

    invoke-static {v1, v0, v2}, Lcom/ttnet/gsdk/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method
