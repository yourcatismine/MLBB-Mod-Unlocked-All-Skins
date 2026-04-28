.class public Lcom/bytedance/watson/assist/api/c$a;
.super Ljava/lang/Object;
.source "IAssistStat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/watson/assist/api/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public batteryLevel:I

.field public batteryThermal:F

.field public cpuHardware:Ljava/lang/String;

.field public isCharging:Z

.field public powerSaveMode:I

.field public processCpuTimeFreqPercent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public thermalStatus:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
