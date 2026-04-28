.class Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;
.super Landroid/os/AsyncTask;
.source "SDKReportManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SDKReportManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "QueryPackageSizeTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;",
        "Ljava/lang/Void;",
        "Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private assetsDataPath:Ljava/lang/String;

.field private beginTime:J

.field private errorDesc:Ljava/lang/String;

.field private latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method static bridge synthetic -$$Nest$fgetassetsDataPath(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->assetsDataPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlatch(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->beginTime:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    iput-object p1, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->assetsDataPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->errorDesc:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->beginTime:J

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;
    .locals 4

    if-eqz p1, :cond_1

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    aget-object p1, p1, v0

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    iget-object v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;

    invoke-direct {v2, p0, p1}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;-><init>(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/Utile;->QueryPackageSize(Landroid/app/Activity;Ljava/lang/String;Lcom/moba/unityplugin/Utile$OnPackageSizeCallback;)V

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1194

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doInBackground, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKReportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object p1

    :cond_1
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->doInBackground([Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->errorDesc:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendLog(Ljava/lang/String;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPostExecute, desc: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->errorDesc:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", freeDiskspace: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mFreeDiskspace:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " MB, totalDiskspace: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mTotalDiskspace:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " MB, packageSize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPackageSize:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " MB, elapsed time: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->beginTime:J

    sub-long/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " milliseconds"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SDKReportManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->onPostExecute(Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V

    return-void
.end method
