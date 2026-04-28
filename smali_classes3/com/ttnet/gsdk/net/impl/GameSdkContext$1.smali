.class Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;
.super Ljava/lang/Object;
.source "GameSdkContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkContext;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ttnet/gsdk/net/impl/GameSdkContext;


# direct methods
.method constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->ensureInitializedOnInitThread()V

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-static {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->access$000(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-static {v2}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->access$100(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)J

    move-result-wide v2

    iget-object v4, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;->this$0:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-interface {v1, v2, v3, v4}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->initRequestContextOnInitThread(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
