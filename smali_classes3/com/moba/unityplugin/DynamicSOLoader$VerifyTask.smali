.class Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;
.super Ljava/lang/Object;
.source "DynamicSOLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/DynamicSOLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VerifyTask"
.end annotation


# instance fields
.field private mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mErrorMsg:Ljava/lang/String;

.field private mFilePath:Ljava/lang/String;

.field private mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

.field private mUseMD5:Z

.field private mUseXXHash:Z

.field private mXXHashSeed:J

.field final synthetic this$0:Lcom/moba/unityplugin/DynamicSOLoader;


# direct methods
.method static bridge synthetic -$$Nest$fgetmErrorLock(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLibraryInfo(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Lcom/moba/unityplugin/LibraryInfo;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmErrorMsg(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorMsg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetErrorMsg(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->getErrorMsg()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLibraryInfo(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Lcom/moba/unityplugin/LibraryInfo;
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->getLibraryInfo()Lcom/moba/unityplugin/LibraryInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misCompleted(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)Z
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->isCompleted()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrun(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->run()V

    return-void
.end method

.method public constructor <init>(Lcom/moba/unityplugin/DynamicSOLoader;Lcom/moba/unityplugin/LibraryInfo;Ljava/lang/String;ZZJ)V
    .locals 4

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->this$0:Lcom/moba/unityplugin/DynamicSOLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mUseMD5:Z

    iput-boolean v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mUseXXHash:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mXXHashSeed:J

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorMsg:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    iput-object p3, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mUseMD5:Z

    iput-boolean p5, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mUseXXHash:Z

    iput-wide p6, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mXXHashSeed:J

    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private getErrorMsg()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorMsg:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method private getLibraryInfo()Lcom/moba/unityplugin/LibraryInfo;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    return-object v0
.end method

.method private isCompleted()Z
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private run()V
    .locals 4

    const-string v0, "VerifyTask, run, name: "

    :try_start_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask$1;-><init>(Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v2, 0x1

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    invoke-virtual {v0}, Lcom/moba/unityplugin/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Throwable: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorMsg:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorMsg:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_0
    return-void

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mErrorLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mIsCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0
.end method


# virtual methods
.method public verifyLibrary([B)Ljava/lang/String;
    .locals 14

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    if-nez v0, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "verifyLibrary, libraryInfo is null, filePath: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-virtual {v0}, Lcom/moba/unityplugin/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_4

    :cond_2
    const-string v1, ", filePath: "

    if-nez p1, :cond_3

    const/16 p1, 0x4000

    :try_start_0
    new-array p1, p1, [B

    :cond_3
    iget-boolean v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mUseXXHash:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ", libraryName: "

    const-string v4, " MS, libraryName: "

    const-string v5, " MS, filePath: "

    const-string v6, ", "

    const-string/jumbo v7, "verifyLibrary, elapsedTime: "

    const-string v8, ""

    if-eqz v2, :cond_8

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    invoke-virtual {v2}, Lcom/moba/unityplugin/LibraryInfo;->getXXHash()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    iget-object v11, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    iget-wide v12, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mXXHashSeed:J

    invoke-static {v11, v12, v13, p1}, Lcom/moba/unityplugin/utils/HashUtils;->FileXXHash(Ljava/lang/String;J[B)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_4

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v11, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sub-long/2addr v12, v9

    iget-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    sget-object v4, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->XXHash:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    invoke-virtual {p1, v4, v12, v13}, Lcom/moba/unityplugin/LibraryInfo;->setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", fileXXHash: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", not equals to libraryXXHash: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    iget-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    sget-object v3, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->XXHash:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    invoke-virtual {p1, v3, v11, v12}, Lcom/moba/unityplugin/LibraryInfo;->setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result p1

    if-eqz p1, :cond_f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", libraryXXHash: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_7
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " MS, fileXXHash is null or empty, filePath: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->this$0:Lcom/moba/unityplugin/DynamicSOLoader;

    invoke-virtual {v2}, Lcom/moba/unityplugin/DynamicSOLoader;->useMD5()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    invoke-virtual {v2}, Lcom/moba/unityplugin/LibraryInfo;->getMD5()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_9

    goto/16 :goto_2

    :cond_9
    iget-object v11, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-static {v11, p1}, Lcom/moba/unityplugin/utils/HashUtils;->FileMD5(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_a

    goto :goto_1

    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    iget-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    sget-object v3, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->MD5:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    invoke-virtual {p1, v3, v11, v12}, Lcom/moba/unityplugin/LibraryInfo;->setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result p1

    if-eqz p1, :cond_f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", libraryMD5: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_b
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    iget-object v4, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    sget-object v8, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->MD5:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    invoke-virtual {v4, v8, v11, v12}, Lcom/moba/unityplugin/LibraryInfo;->setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", fileMD5: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", not equals to libraryMD5: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    move-object v8, p1

    goto :goto_3

    :cond_d
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v9

    iget-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mLibraryInfo:Lcom/moba/unityplugin/LibraryInfo;

    sget-object v4, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->MD5:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    invoke-virtual {p1, v4, v2, v3}, Lcom/moba/unityplugin/LibraryInfo;->setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", libraryMD5 is null or empty, libraryName: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "verifyLibrary, libraryName: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Throwable: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_f
    :goto_3
    return-object v8

    :cond_10
    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "verifyLibrary, libraryName is null or empty, filePath: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_11
    :goto_5
    const-string/jumbo p1, "verifyLibrary, filePath is null or empty"

    return-object p1
.end method
