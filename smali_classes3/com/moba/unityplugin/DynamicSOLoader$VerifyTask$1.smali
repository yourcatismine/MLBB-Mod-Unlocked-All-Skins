.class Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;
.super Ljava/lang/Object;
.source "DynamicSOLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmErrorLock(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->verifyLibrary([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fputmErrorMsg(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v1}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmErrorLock(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v1}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmIsCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmErrorLock(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;->this$1:Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmIsCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
