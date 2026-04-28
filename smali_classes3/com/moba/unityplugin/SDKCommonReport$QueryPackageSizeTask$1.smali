.class Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;
.super Ljava/lang/Object;
.source "SDKCommonReport.java"

# interfaces
.implements Lcom/moba/unityplugin/Utile$OnPackageSizeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->doInBackground([Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;)Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;

.field final synthetic val$assetsDataPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;->this$0:Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;

    iput-object p2, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;->val$assetsDataPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStats(JJJ)V
    .locals 5

    const-string p1, "SDKCommonReport"

    const/4 p2, 0x0

    const/4 p3, 0x3

    const/4 p3, 0x0

    const/4 p4, 0x3

    :goto_0
    add-int/lit8 p5, p4, -0x1

    if-lez p4, :cond_6

    const/high16 p4, 0x49800000    # 1048576.0f

    const/high16 p6, 0x3f800000    # 1.0f

    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    iget-object v1, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;->val$assetsDataPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v3

    long-to-float v0, v1

    mul-float v0, v0, p6

    div-float/2addr v0, p4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    long-to-float v0, v3

    mul-float v0, v0, p6

    div-float/2addr v0, p4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p3

    if-gtz p3, :cond_0

    const-string v0, "SendColdStartReport, StatFs, 1, can not get total disk space"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SendColdStartReport, StatFs, 1, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    if-lez p2, :cond_1

    if-gtz p3, :cond_4

    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask$1;->val$assetsDataPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-gtz p2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v1

    long-to-float v1, v1

    mul-float v1, v1, p6

    div-float/2addr v1, p4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p2

    :cond_2
    if-gtz p3, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v0

    long-to-float v0, v0

    mul-float v0, v0, p6

    div-float/2addr v0, p4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p3

    :cond_3
    if-gtz p3, :cond_4

    const-string p4, "SendColdStartReport, StatFs, 2, can not get total disk space"

    invoke-static {p1, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p4

    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "SendColdStartReport, StatFs, 2, Throwable: "

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    if-lez p3, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfget_diskSpaceInfo()Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    move-result-object p1

    const/4 p4, 0x1

    iput-boolean p4, p1, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mGetInfo:Z

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfget_diskSpaceInfo()Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    move-result-object p1

    iput p2, p1, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mFreeDiskspace:I

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfget_diskSpaceInfo()Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    move-result-object p1

    iput p3, p1, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mTotalDiskspace:I

    goto :goto_3

    :cond_5
    move p4, p5

    goto/16 :goto_0

    :cond_6
    :goto_3
    return-void
.end method
