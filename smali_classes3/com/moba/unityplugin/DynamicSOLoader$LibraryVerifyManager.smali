.class Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;
.super Ljava/lang/Object;
.source "DynamicSOLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/DynamicSOLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LibraryVerifyManager"
.end annotation


# instance fields
.field private mListLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mVerifyTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/moba/unityplugin/DynamicSOLoader;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/DynamicSOLoader;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->this$0:Lcom/moba/unityplugin/DynamicSOLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method


# virtual methods
.method public addTask(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)V
    .locals 5

    const-string v0, "LibraryVerifyManager, addTask, name: "

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmLibraryInfo(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Lcom/moba/unityplugin/LibraryInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/moba/unityplugin/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", taskCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$mrun(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmLibraryInfo(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Lcom/moba/unityplugin/LibraryInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moba/unityplugin/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    return-void

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public getLastVerifyFailedTask()Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$misCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$mgetErrorMsg(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "LibraryVerifyManager, getLastVerifyFailedTask, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :goto_2
    return-object v1

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public getTotalVerifyType()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$misCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$fgetmLibraryInfo(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Lcom/moba/unityplugin/LibraryInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/LibraryInfo;->getVerifyType()Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "LibraryVerifyManager, getTotalVerifyType, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :goto_2
    return-object v0

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public isCompleted()Z
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    iget-object v3, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mVerifyTasks:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;

    invoke-static {v3}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->-$$Nest$misCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iget-object v3, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "LibraryVerifyManager, isCompleted, Throwable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_2

    return v0

    :cond_2
    return v2

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$LibraryVerifyManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method
