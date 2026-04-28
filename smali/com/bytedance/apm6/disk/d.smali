.class public Lcom/bytedance/apm6/disk/d;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "DiskReportEvent.java"


# static fields
.field private static final j:Ljava/lang/String; = "disk"

.field private static final k:Ljava/lang/String; = "data"

.field private static final l:Ljava/lang/String; = "cache"

.field private static final m:Ljava/lang/String; = "total"

.field private static final n:Ljava/lang/String; = "rom_free"

.field private static final o:Ljava/lang/String; = "app_usage"

.field private static final p:Ljava/lang/String; = "total_capacity"

.field private static final q:Ljava/lang/String; = "free_capacity"

.field private static final r:Ljava/lang/String; = "app_occupied_rate"

.field private static final s:Ljava/lang/String; = "top_usage"

.field private static final t:Ljava/lang/String; = "exception_folders"

.field private static final u:Ljava/lang/String; = "outdated_files"

.field private static final v:Ljava/lang/String; = "disk_info"


# instance fields
.field private A:J

.field private B:J

.field private C:J

.field private D:D

.field private E:Lorg/json/JSONArray;

.field private F:Lorg/json/JSONArray;

.field private G:Lorg/json/JSONArray;

.field private H:Lorg/json/JSONArray;

.field private w:J

.field private x:J

.field private y:J

.field private z:J


# direct methods
.method public constructor <init>(JJJJJJJDLorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    move-wide v1, p1

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->w:J

    move-wide v1, p3

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->x:J

    move-wide v1, p5

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->y:J

    move-wide v1, p7

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->z:J

    move-wide v1, p9

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->A:J

    move-wide v1, p11

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->B:J

    move-wide/from16 v1, p13

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->C:J

    move-wide/from16 v1, p15

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/d;->D:D

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/bytedance/apm6/disk/d;->E:Lorg/json/JSONArray;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/bytedance/apm6/disk/d;->F:Lorg/json/JSONArray;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/bytedance/apm6/disk/d;->G:Lorg/json/JSONArray;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/bytedance/apm6/disk/d;->H:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "disk"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->w:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    const-string v5, "data"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_0
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->x:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    const-string v5, "cache"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->y:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    const-string v5, "total"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_2
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->z:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_3

    const-string v5, "rom_free"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_3
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->A:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_4

    const-string v5, "app_usage"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->B:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_5

    const-string v5, "total_capacity"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_5
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->C:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_6

    const-string v3, "free_capacity"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_6
    iget-wide v1, p0, Lcom/bytedance/apm6/disk/d;->D:D

    const-wide/16 v3, 0x0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_7

    const-string v3, "app_occupied_rate"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    return-object v0
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "scene"

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "process_name"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_front"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected d()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm6/disk/d;->H:Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    const-string v2, "disk_info"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm6/disk/d;->E:Lorg/json/JSONArray;

    if-eqz v1, :cond_1

    const-string v2, "top_usage"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm6/disk/d;->F:Lorg/json/JSONArray;

    if-eqz v1, :cond_2

    const-string v2, "exception_folders"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v1, p0, Lcom/bytedance/apm6/disk/d;->G:Lorg/json/JSONArray;

    if-eqz v1, :cond_3

    const-string v2, "outdated_files"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-object v0
.end method

.method protected getFilters()Lorg/json/JSONObject;
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm6/perf/base/e;->getRealTimeMemInfo()Lorg/json/JSONObject;

    move-result-object v1

    :try_start_0
    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
