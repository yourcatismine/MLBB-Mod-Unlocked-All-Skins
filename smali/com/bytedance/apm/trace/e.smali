.class public Lcom/bytedance/apm/trace/e;
.super Ljava/lang/Object;
.source "TraceConfig.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final KEY_FRAGMENT_CREATE_TO_VIEW_SHOW_TIME:Ljava/lang/String; = "fragmentOnCreateToViewShow"

.field public static final KEY_FRAGMENT_HIDECHANGED_TO_VIEW_SHOW_TIME:Ljava/lang/String; = "fragmentOnHiddenChangedToViewShow"

.field public static final KEY_FRAGMENT_VISIBLEHINT_TO_VIEW_SHOW_TIME:Ljava/lang/String; = "fragmentUserVisibleToViewShow"

.field public static final KEY_PAGE_LOAD_TO_VIEW_SHOW_TIME:Ljava/lang/String; = "activityOnCreateToViewShow"


# instance fields
.field private a:J

.field private b:Z

.field private c:I

.field private d:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/bytedance/apm/trace/e;->a:J

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/bytedance/apm/trace/e;->c:I

    return-void
.end method


# virtual methods
.method public getEvilMethodThresholdMs()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/trace/e;->c:I

    return v0
.end method

.method public getMaxWaitViewShowTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/e;->a:J

    return-wide v0
.end method

.method public isDropFrameReportEvilMethodSwitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/e;->d:Z

    return v0
.end method

.method public isPageAnnotationTraceTimeSwitchOn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/e;->b:Z

    return v0
.end method

.method public setAnnotationPageTimeTraceSwitch(Z)Lcom/bytedance/apm/trace/e;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/trace/e;->b:Z

    return-object p0
.end method

.method public setBlockThresholdMs(I)Lcom/bytedance/apm/trace/e;
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/trace/e;->c:I

    return-object p0
.end method

.method public setDropFrameReportStackSwitch(Z)Lcom/bytedance/apm/trace/e;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/trace/e;->d:Z

    return-object p0
.end method

.method public setMaxWaitViewShowTime(J)Lcom/bytedance/apm/trace/e;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/e;->a:J

    return-object p0
.end method

.method public setSwitch(Z)Lcom/bytedance/apm/trace/e;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/trace/e;->setAnnotationPageTimeTraceSwitch(Z)Lcom/bytedance/apm/trace/e;

    move-result-object p1

    return-object p1
.end method
