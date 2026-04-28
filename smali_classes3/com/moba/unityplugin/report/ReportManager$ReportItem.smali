.class public Lcom/moba/unityplugin/report/ReportManager$ReportItem;
.super Ljava/lang/Object;
.source "ReportManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/report/ReportManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReportItem"
.end annotation


# instance fields
.field public mAccountId:J

.field public mContent:Ljava/lang/String;

.field public mIndex:J

.field public mPrefix:Ljava/lang/String;

.field public mStartupTime:J

.field public mZoneId:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mZoneId:J

    iput-wide v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mAccountId:J

    iput-wide v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mIndex:J

    iput-wide v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mStartupTime:J

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mPrefix:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mContent:Ljava/lang/String;

    return-void
.end method
