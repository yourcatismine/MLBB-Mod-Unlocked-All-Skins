.class public Lcom/moba/sevenzip/SevenZipManager;
.super Ljava/lang/Object;
.source "SevenZipManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;,
        Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SevenZipManager"

.field private static mInstance:Lcom/moba/sevenzip/SevenZipManager;


# instance fields
.field private mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mFinalTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

.field private mFinalTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/sevenzip/SevenZipTask;",
            ">;"
        }
    .end annotation
.end field

.field private mHandlerCallback:Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

.field private mListLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

.field private mTaskFailedCount:I

.field private mTaskSucceededCount:I

.field private mTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/sevenzip/SevenZipTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipManager;->mHandlerCallback:Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskFailedCount(Lcom/moba/sevenzip/SevenZipManager;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskFailedCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskSucceededCount(Lcom/moba/sevenzip/SevenZipManager;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskSucceededCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmTaskFailedCount(Lcom/moba/sevenzip/SevenZipManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskFailedCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTaskSucceededCount(Lcom/moba/sevenzip/SevenZipManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskSucceededCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$maddFinalTask(Lcom/moba/sevenzip/SevenZipManager;Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/sevenzip/SevenZipManager;->addFinalTask(Lcom/moba/sevenzip/SevenZipTask;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessFinalTask(Lcom/moba/sevenzip/SevenZipManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/sevenzip/SevenZipManager;->processFinalTask()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveTask(Lcom/moba/sevenzip/SevenZipManager;Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/sevenzip/SevenZipManager;->removeTask(Lcom/moba/sevenzip/SevenZipTask;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mHandlerCallback:Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskSucceededCount:I

    iput v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskFailedCount:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    const-string v1, "Default"

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, p0, v2}, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;-><init>(Lcom/moba/sevenzip/SevenZipManager;Ljava/lang/String;Lcom/moba/sevenzip/SevenZipManager;Z)V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    const-string v1, "Final"

    invoke-direct {v0, p0, v1, p0}, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;-><init>(Lcom/moba/sevenzip/SevenZipManager;Ljava/lang/String;Lcom/moba/sevenzip/SevenZipManager;)V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    return-void
.end method

.method private addFinalTask(Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 7

    const-string v0, "addFinalTask, id: "

    const/4 v1, 0x0

    const-string v2, "SevenZipManager"

    if-nez p1, :cond_0

    const-string p1, "addFinalTask, task is null"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", taskCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1
.end method

.method private createTask(JLjava/lang/String;Ljava/lang/String;)Lcom/moba/sevenzip/SevenZipTask;
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const-string v3, "SevenZipManager"

    cmp-long v4, p1, v0

    if-gtz v4, :cond_0

    const-string p1, "createTask, id is null or empty"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_0
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_5

    :cond_1
    if-eqz p4, :cond_7

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_4

    :cond_2
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_4

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/moba/sevenzip/SevenZipTask;

    invoke-virtual {v4}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4}, Lcom/moba/sevenzip/SevenZipTask;->getOutputDir()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createTask, task is already exists, filePath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", outputDir: "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    if-nez v0, :cond_6

    new-instance p3, Lcom/moba/sevenzip/SevenZipTask;

    invoke-direct {p3, p1, p2}, Lcom/moba/sevenzip/SevenZipTask;-><init>(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "createTask, id: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", add task to list failed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_5
    move-object v2, p3

    goto :goto_3

    :catchall_0
    move-exception p1

    move-object v2, p3

    goto :goto_2

    :catchall_1
    move-exception p1

    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "createTask, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_3
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v2

    :cond_7
    :goto_4
    const-string p1, "createTask, outputDir is null or empty"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_8
    :goto_5
    const-string p1, "createTask, filePath is null or empty"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public static getInstance()Lcom/moba/sevenzip/SevenZipManager;
    .locals 2

    sget-object v0, Lcom/moba/sevenzip/SevenZipManager;->mInstance:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/sevenzip/SevenZipManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/sevenzip/SevenZipManager;->mInstance:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/sevenzip/SevenZipManager;

    invoke-direct {v1}, Lcom/moba/sevenzip/SevenZipManager;-><init>()V

    sput-object v1, Lcom/moba/sevenzip/SevenZipManager;->mInstance:Lcom/moba/sevenzip/SevenZipManager;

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
    sget-object v0, Lcom/moba/sevenzip/SevenZipManager;->mInstance:Lcom/moba/sevenzip/SevenZipManager;

    return-object v0
.end method

.method private processFinalTask()V
    .locals 10

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moba/sevenzip/SevenZipTask;

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getType()Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v1

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    if-ne v1, v2, :cond_0

    new-instance v3, Lcom/moba/sevenzip/SevenZipTask;

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v1

    invoke-direct {v3, v1, v2}, Lcom/moba/sevenzip/SevenZipTask;-><init>(J)V

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getAssetManager()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getOutputDir()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getBufSize()J

    move-result-wide v7

    iget-object v9, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    invoke-virtual/range {v3 .. v9}, Lcom/moba/sevenzip/SevenZipTask;->extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getType()Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v1

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    if-ne v1, v2, :cond_1

    new-instance v3, Lcom/moba/sevenzip/SevenZipTask;

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v1

    invoke-direct {v3, v1, v2}, Lcom/moba/sevenzip/SevenZipTask;-><init>(J)V

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getOutputDir()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getBufSize()J

    move-result-wide v6

    iget-object v8, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    invoke-virtual/range {v3 .. v8}, Lcom/moba/sevenzip/SevenZipTask;->extractFile(Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "processFinalTask, taskId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", taskType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/moba/sevenzip/SevenZipTask;->getType()Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", is not implemented"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SevenZipManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-direct {p0, v0}, Lcom/moba/sevenzip/SevenZipManager;->removeFinalTask(Lcom/moba/sevenzip/SevenZipTask;)Z

    return-void
.end method

.method private removeFinalTask(Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 7

    const-string v0, "removeFinalTask, id: "

    const/4 v1, 0x0

    const-string v2, "SevenZipManager"

    if-nez p1, :cond_0

    const-string p1, "removeFinalTask, task is null"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", taskCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1
.end method

.method private removeTask(Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 7

    const-string v0, "removeTask, id: "

    const/4 v1, 0x0

    const-string v2, "SevenZipManager"

    if-nez p1, :cond_0

    const-string p1, "removeTask, task is null"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", taskCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1
.end method


# virtual methods
.method public addAssetTask(JLandroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 11

    move-object v1, p0

    const/4 v2, 0x0

    const-string v3, "SevenZipManager"

    if-nez p3, :cond_0

    const-string v0, "addAssetTask, assetManager is null"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_0
    const-wide/16 v4, 0x0

    cmp-long v0, p6, v4

    if-gtz v0, :cond_1

    const-wide/32 v4, 0x1000000

    move-wide v8, v4

    goto :goto_0

    :cond_1
    move-wide/from16 v8, p6

    :goto_0
    move-wide v4, p1

    move-object v0, p4

    move-object/from16 v7, p5

    :try_start_0
    invoke-direct {p0, p1, p2, p4, v7}, Lcom/moba/sevenzip/SevenZipManager;->createTask(JLjava/lang/String;Ljava/lang/String;)Lcom/moba/sevenzip/SevenZipTask;

    move-result-object v4

    if-eqz v4, :cond_2

    const/4 v2, 0x1

    iget-object v10, v1, Lcom/moba/sevenzip/SevenZipManager;->mTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    invoke-virtual/range {v4 .. v10}, Lcom/moba/sevenzip/SevenZipTask;->extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "addAssetTask, Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return v2
.end method

.method public addFileTask(JLjava/lang/String;Ljava/lang/String;J)Z
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-gtz v2, :cond_0

    const-wide/32 p5, 0x1000000

    :cond_0
    move-wide v3, p5

    const/4 p5, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/sevenzip/SevenZipManager;->createTask(JLjava/lang/String;Ljava/lang/String;)Lcom/moba/sevenzip/SevenZipTask;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 p5, 0x1

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskCallbackListener:Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;

    move-object v1, p3

    move-object v2, p4

    invoke-virtual/range {v0 .. v5}, Lcom/moba/sevenzip/SevenZipTask;->extractFile(Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "addFileTask, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SevenZipManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return p5
.end method

.method public getFinalTaskRemainingCount()I
    .locals 2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalTasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager;->mFinalListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0
.end method

.method public getTaskFailedCount()I
    .locals 1

    iget v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskFailedCount:I

    return v0
.end method

.method public getTaskRemainingCount()I
    .locals 2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager;->mListLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0
.end method

.method public getTaskSucceededCount()I
    .locals 1

    iget v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mTaskSucceededCount:I

    return v0
.end method

.method public setHandlerCallback(Landroid/os/Looper;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 1

    new-instance v0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    invoke-direct {v0, p0, p1, p2}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;-><init>(Lcom/moba/sevenzip/SevenZipManager;Landroid/os/Looper;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipManager;->mHandlerCallback:Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    return-void
.end method
