.class Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;
.super Ljava/lang/Object;
.source "SDKReportManager.java"

# interfaces
.implements Lcom/moba/unityplugin/Utile$OnPackageSizeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->doInBackground([Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

.field final synthetic val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->this$0:Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

    iput-object p2, p0, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStats(JJJ)V
    .locals 16

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    const-string v8, "SDKReportManager"

    const/4 v0, 0x0

    const/4 v9, 0x3

    const/4 v0, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    add-int/lit8 v11, v0, -0x1

    if-lez v0, :cond_6

    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    iget-object v14, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->this$0:Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

    invoke-static {v14}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->-$$Nest$fgetassetsDataPath(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v14

    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v12

    long-to-float v0, v14

    const/high16 v14, 0x3f800000    # 1.0f

    mul-float v0, v0, v14

    const/high16 v15, 0x49800000    # 1048576.0f

    div-float/2addr v0, v15

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v9

    long-to-float v0, v12

    mul-float v0, v0, v14

    div-float/2addr v0, v15

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v10

    if-gtz v10, :cond_0

    const-string v0, "doInBackground, StatFs, 1, can not get total disk space"

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "doInBackground, StatFs, 1, Throwable: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    if-lez v9, :cond_1

    if-gtz v10, :cond_4

    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/File;

    iget-object v12, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->this$0:Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

    invoke-static {v12}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->-$$Nest$fgetassetsDataPath(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-gtz v9, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v12

    long-to-float v12, v12

    const/high16 v13, 0x3f800000    # 1.0f

    mul-float v12, v12, v13

    const/high16 v13, 0x49800000    # 1048576.0f

    div-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v9

    :cond_2
    if-gtz v10, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v12

    long-to-float v0, v12

    const/high16 v12, 0x3f800000    # 1.0f

    mul-float v0, v0, v12

    const/high16 v12, 0x49800000    # 1048576.0f

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v10

    :cond_3
    if-gtz v10, :cond_4

    const-string v0, "doInBackground, StatFs, 2, can not get total disk space"

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "doInBackground, StatFs, 2, Throwable: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    if-lez v10, :cond_5

    goto :goto_4

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "doInBackground, StatFs, try to get total disk space, remainingCount: "

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v12, 0x32

    :try_start_2
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    nop

    :goto_3
    move v0, v11

    goto/16 :goto_0

    :cond_6
    :goto_4
    add-long v11, v2, v4

    add-long/2addr v11, v6

    long-to-float v0, v11

    const/high16 v8, 0x35800000

    mul-float v0, v0, v8

    float-to-double v11, v0

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-long v11, v11

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    iput v9, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mFreeDiskspace:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    iput v10, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mTotalDiskspace:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    long-to-int v9, v11

    iput v9, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPackageSize:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    long-to-float v2, v2

    mul-float v2, v2, v8

    float-to-int v2, v2

    iput v2, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAppSize:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    long-to-float v2, v4

    mul-float v2, v2, v8

    float-to-int v2, v2

    iput v2, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mDataSize:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->val$info:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    long-to-float v2, v6

    mul-float v2, v2, v8

    float-to-int v2, v2

    iput v2, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCacheSize:I

    iget-object v0, v1, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask$1;->this$0:Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

    invoke-static {v0}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->-$$Nest$fgetlatch(Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
