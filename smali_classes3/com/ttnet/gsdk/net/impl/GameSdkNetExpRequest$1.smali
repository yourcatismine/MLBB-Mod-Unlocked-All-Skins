.class Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;
.super Ljava/lang/Object;
.source "GameSdkNetExpRequest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->onNetExpRequestComplete(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

.field final synthetic val$canceled:Z

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;ZLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    iput-boolean p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->val$canceled:Z

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-boolean v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->val$canceled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    invoke-static {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->access$000(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    invoke-static {v1}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->access$100(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    invoke-static {v1}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->access$200(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    invoke-static {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->access$300(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

    move-result-object v0

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;->val$report:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;->onNetDiagnosisRequestComplete(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->access$400()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Exception in callback: "

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/ttnet/gsdk/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
