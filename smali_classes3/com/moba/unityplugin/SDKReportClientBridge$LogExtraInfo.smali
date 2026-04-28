.class public Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;
.super Ljava/lang/Object;
.source "SDKReportClientBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SDKReportClientBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LogExtraInfo"
.end annotation


# instance fields
.field public mAppSize:I

.field public mAvailableMemory:I

.field public mCPUMaxFreq:I

.field public mCacheSize:I

.field public mDataSize:I

.field public mFreeDiskspace:I

.field public mPSSBegin:I

.field public mPSSEnd:I

.field public mPackageSize:I

.field public mSystemMemory:I

.field public mThreadCount:I

.field public mTotalDiskspace:I

.field public mUnzipErrorFile:Ljava/lang/String;

.field public mUnzipTotalTimeMS:J

.field public mUnzipVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipTotalTimeMS:J

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipErrorFile:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mFreeDiskspace:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mTotalDiskspace:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPackageSize:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAppSize:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mDataSize:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCacheSize:I

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipVersion:Ljava/lang/String;

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCPUMaxFreq:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mSystemMemory:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAvailableMemory:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSBegin:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSEnd:I

    iput v1, p0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mThreadCount:I

    return-void
.end method
