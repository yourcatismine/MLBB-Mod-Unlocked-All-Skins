.class Lcom/moba/unityplugin/AndroidUtile$Status;
.super Ljava/lang/Object;
.source "AndroidUtile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/AndroidUtile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Status"
.end annotation


# instance fields
.field public idletime:J

.field public iowaittime:J

.field public irqtime:J

.field public nicetime:J

.field public softirqtime:J

.field public systemtime:J

.field public usertime:J


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTotalTime()J
    .locals 4

    iget-wide v0, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->usertime:J

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->nicetime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->systemtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->idletime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->iowaittime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->irqtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/AndroidUtile$Status;->softirqtime:J

    add-long/2addr v0, v2

    return-wide v0
.end method
