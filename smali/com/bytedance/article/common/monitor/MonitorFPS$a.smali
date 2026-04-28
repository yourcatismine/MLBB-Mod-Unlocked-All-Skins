.class Lcom/bytedance/article/common/monitor/MonitorFPS$a;
.super Ljava/lang/Object;
.source "MonitorFPS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/article/common/monitor/MonitorFPS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field public firstTime:J

.field public times:I

.field public value:F


# direct methods
.method public constructor <init>(IFJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->times:I

    iput p2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->value:F

    iput-wide p3, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->firstTime:J

    return-void
.end method
