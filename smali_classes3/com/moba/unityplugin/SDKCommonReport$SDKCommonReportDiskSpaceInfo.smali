.class public Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;
.super Ljava/lang/Object;
.source "SDKCommonReport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SDKCommonReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SDKCommonReportDiskSpaceInfo"
.end annotation


# instance fields
.field public mFreeDiskspace:I

.field public mGetInfo:Z

.field public mTotalDiskspace:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mGetInfo:Z

    iput v0, p0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mFreeDiskspace:I

    iput v0, p0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mTotalDiskspace:I

    return-void
.end method
