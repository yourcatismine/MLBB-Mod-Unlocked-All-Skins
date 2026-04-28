.class public Lcom/benchmark/port/BTCFeature;
.super Ljava/lang/Object;
.source "BTCFeature.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/benchmark/port/BTCFeature$BTCFeatureKind;
    }
.end annotation


# static fields
.field public static DEVICE_APP_LAUNCH_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_CPU_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_GPU_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_IO_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_MEMORY_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_OVERALL_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_BATTERYEL_ECTRICCURRENT:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_BATTERY_LEVEL:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_CPU_PROCESS_USAGE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_CPU_SPEED:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_REMAIN_MEMORY:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_TEMPERATURE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_RUNTIME_VIRTUAL_MEMORY:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_VIDEO_PLAY_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_VIDEO_RECORD_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

.field public static DEVICE_VIDEO_SCORE:Lcom/benchmark/port/BTCFeature;


# instance fields
.field public mKey:Ljava/lang/String;

.field public mKind:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "overall_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_OVERALL_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "cpu_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_CPU_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "gpu_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_GPU_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "memory_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_MEMORY_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string/jumbo v1, "video_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "io_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_IO_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string/jumbo v1, "video_play_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_PLAY_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "app_launch_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_APP_LAUNCH_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string/jumbo v1, "video_record_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_RECORD_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string/jumbo v1, "virtual_memory"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_VIRTUAL_MEMORY:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "temp"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_TEMPERATURE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "battery"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_BATTERY_LEVEL:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "cpu_speed"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_CPU_SPEED:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "cpu_process_usage"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_CPU_PROCESS_USAGE:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "remain_memory"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_REMAIN_MEMORY:Lcom/benchmark/port/BTCFeature;

    new-instance v0, Lcom/benchmark/port/BTCFeature;

    const-string v1, "battery_ectriccurrent"

    sget-object v2, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature;-><init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V

    sput-object v0, Lcom/benchmark/port/BTCFeature;->DEVICE_RUNTIME_BATTERYEL_ECTRICCURRENT:Lcom/benchmark/port/BTCFeature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/benchmark/port/BTCFeature;->mKind:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    return-void
.end method
