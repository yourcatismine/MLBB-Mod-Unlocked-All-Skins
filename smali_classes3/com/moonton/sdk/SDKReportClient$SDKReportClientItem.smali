.class Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;
.super Ljava/lang/Object;
.source "SDKReportClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moonton/sdk/SDKReportClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SDKReportClientItem"
.end annotation


# instance fields
.field public mCurrentTime:J

.field public mLogErrorDesc:Ljava/lang/String;

.field public mLogExtraInfo:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

.field public mLogIndex:I

.field public mLogStepDesc:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogStepDesc:Ljava/lang/String;

    iput-object v0, p0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogErrorDesc:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogExtraInfo:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    return-void
.end method
