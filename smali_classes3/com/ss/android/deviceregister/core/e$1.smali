.class Lcom/ss/android/deviceregister/core/e$1;
.super Ljava/lang/Object;
.source "RegisterServiceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/core/e;->resetDidWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/deviceregister/core/e;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/e;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e$1;->a:Lcom/ss/android/deviceregister/core/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$1;->a:Lcom/ss/android/deviceregister/core/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$1;->a:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/n;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$1;->a:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/n;

    move-result-object v1

    invoke-interface {v1}, Lcom/ss/android/deviceregister/n;->onTimeout()V

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$1;->a:Lcom/ss/android/deviceregister/core/e;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;Lcom/ss/android/deviceregister/n;)Lcom/ss/android/deviceregister/n;

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
