.class Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;
.super Landroid/os/AsyncTask;
.source "SDKCommonReport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SDKCommonReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "QueryPackageSizeTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;",
        "Ljava/lang/Void;",
        "Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    iput-object p1, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;)Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;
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

    iput-object v0, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;

    invoke-direct {v3, p0, v0}, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;-><init>(Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;Ljava/lang/String;)V

    invoke-static {v1, v2, v3}, Lcom/moba/unityplugin/Utile;->QueryPackageSize(Landroid/app/Activity;Ljava/lang/String;Lcom/moba/unityplugin/Utile$OnPackageSizeCallback;)V

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->latch:Ljava/util/concurrent/CountDownLatch;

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

    const-string v1, "SDKCommonReport"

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

    check-cast p1, [Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->doInBackground([Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;)Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    move-result-object p1

    return-object p1
.end method
