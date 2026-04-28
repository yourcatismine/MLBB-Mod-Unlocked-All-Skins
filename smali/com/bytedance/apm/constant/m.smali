.class public Lcom/bytedance/apm/constant/m;
.super Ljava/lang/Object;
.source "ReportTypeConstants.java"


# static fields
.field public static final sUploadTypeListInDefaultReportType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final sUploadTypeListInExceptionType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final sUploadTypeListInTraceType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const-string v0, "timer"

    const-string v1, "count"

    const-string v2, "disk"

    const-string v3, "memory"

    const-string v4, "cpu"

    const-string v5, "fps"

    const-string v6, "traffic"

    const-string v7, "start"

    const-string v8, "page_load"

    const-string v9, "image_monitor"

    const-string v10, "api_all"

    const-string v11, "api_error"

    const-string v12, "common_log"

    const-string v13, "service_monitor"

    const-string v14, "performance_monitor"

    const-string v15, "ui_action"

    filled-new-array/range {v0 .. v15}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/constant/m;->sUploadTypeListInDefaultReportType:Ljava/util/List;

    const-string v1, "block_monitor"

    const-string v2, "serious_block_monitor"

    const-string v3, "memory_object_monitor"

    const-string v4, "drop_frame_stack"

    const-string v5, "cpu_trace"

    const-string v6, "battery_trace"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/constant/m;->sUploadTypeListInExceptionType:Ljava/util/List;

    const-string v0, "tracing"

    const-string v1, "batch_tracing"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/constant/m;->sUploadTypeListInTraceType:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
