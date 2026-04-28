.class public final Lcom/bytedance/apm6/memory/monitorable/a;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "MemoryPerfDataEvent.java"


# static fields
.field private static final A:Ljava/lang/String; = "gc_time"

.field private static final B:Ljava/lang/String; = "block_gc_count"

.field private static final C:Ljava/lang/String; = "block_gc_time"

.field private static final j:Ljava/lang/String; = "memory"

.field private static final k:Ljava/lang/String; = "dalvik_pss_background"

.field private static final l:Ljava/lang/String; = "native_pss_background"

.field private static final m:Ljava/lang/String; = "total_pss_background"

.field private static final n:Ljava/lang/String; = "graphics_background"

.field private static final o:Ljava/lang/String; = "vm_size_background"

.field private static final p:Ljava/lang/String; = "dalvik_pss_foreground"

.field private static final q:Ljava/lang/String; = "native_pss_foreground"

.field private static final r:Ljava/lang/String; = "total_pss_foreground"

.field private static final s:Ljava/lang/String; = "graphics_foreground"

.field private static final t:Ljava/lang/String; = "vm_size_foreground"

.field private static final u:Ljava/lang/String; = "java_heap_background_used_rate"

.field private static final v:Ljava/lang/String; = "java_heap_foreground_used_rate"

.field private static final w:Ljava/lang/String; = "java_heap_background"

.field private static final x:Ljava/lang/String; = "java_heap_foreground"

.field private static final y:Ljava/lang/String; = "reach_top_java"

.field private static final z:Ljava/lang/String; = "gc_count"


# instance fields
.field private D:J

.field private E:J

.field private F:J

.field private G:J

.field private H:Z

.field private I:J

.field private J:J

.field private K:J

.field private L:J

.field private M:J

.field private N:J

.field private O:D

.field private P:Z

.field private Q:Z

.field private R:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JJJJZJJJJJJDZZ)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    move-wide v1, p1

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->D:J

    move-wide v1, p3

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->E:J

    move-wide v1, p5

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->F:J

    move-wide v1, p7

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->G:J

    move v1, p9

    iput-boolean v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    move-wide v1, p10

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->I:J

    move-wide v1, p12

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->J:J

    move-wide/from16 v1, p14

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->K:J

    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->L:J

    move-wide/from16 v1, p18

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->M:J

    move-wide/from16 v1, p20

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->N:J

    move-wide/from16 v1, p22

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->O:D

    move/from16 v1, p24

    iput-boolean v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->P:Z

    move/from16 v1, p25

    iput-boolean v1, v0, Lcom/bytedance/apm6/memory/monitorable/a;->Q:Z

    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/memory/monitorable/a;->R:Ljava/util/Map;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_2
    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "memory"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "gc_count"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->D:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "gc_time"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->E:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "block_gc_count"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->F:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "block_gc_time"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->G:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    if-eqz v1, :cond_0

    const-string v1, "dalvik_pss_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->L:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "native_pss_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->I:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "total_pss_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->J:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "java_heap_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->K:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "java_heap_background_used_rate"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->O:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v1, "vm_size_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->N:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "graphics_background"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->M:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string v1, "dalvik_pss_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->L:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "native_pss_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->I:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "total_pss_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->J:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "java_heap_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->K:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "java_heap_foreground_used_rate"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->O:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v1, "vm_size_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->N:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "graphics_foreground"

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->M:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :goto_0
    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->P:Z

    if-eqz v1, :cond_1

    const-string v1, "reach_top_java"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_1
    invoke-direct {p0, v0}, Lcom/bytedance/apm6/memory/monitorable/a;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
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

    iget-boolean v2, p0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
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

.method public getFilters()Lorg/json/JSONObject;
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson()Lorg/json/JSONObject;

    move-result-object v0

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->Q:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm6/perf/base/e;->getRealTimeMemInfo()Lorg/json/JSONObject;

    move-result-object v1

    :try_start_0
    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const-class v1, Lcom/bytedance/apm6/service/device/a;

    invoke-static {v1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/service/device/a;

    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Lcom/bytedance/apm6/service/device/a;->getDeviceInfo()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-object v0
.end method

.method public getJavaUsedMemoryRate()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/memory/monitorable/a;->O:D

    return-wide v0
.end method

.method public getMemoryCollectInfo()Lcom/bytedance/apm6/memory/bean/a;
    .locals 3

    new-instance v0, Lcom/bytedance/apm6/memory/bean/a;

    invoke-direct {v0}, Lcom/bytedance/apm6/memory/bean/a;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->D:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->gcCount:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->E:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->gcTime:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->F:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->blockingGcCount:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->G:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->blockingGcTime:J

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    iput-boolean v1, v0, Lcom/bytedance/apm6/memory/bean/a;->background:Z

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->I:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->nativePss:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->J:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->totalPss:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->K:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->javaUsedMemory:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->L:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->dalvikUsedSize:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->M:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->graphics:J

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->N:J

    iput-wide v1, v0, Lcom/bytedance/apm6/memory/bean/a;->vmSize:J

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->P:Z

    iput-boolean v1, v0, Lcom/bytedance/apm6/memory/bean/a;->isMemoryReachTop:Z

    return-object v0
.end method

.method public isBackground()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    return v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setMmapInfo(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->R:Ljava/util/Map;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MemoryPerfMonitorable{gcCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->D:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", gcTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->E:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockingGcCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->F:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockingGcTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->G:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", background="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->H:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", nativePss="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->I:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", totalPss="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->J:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", javaUsedMemory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->K:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dalvikUsedSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->L:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", graphics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->M:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", vmSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->N:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", javaUsedMemoryRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->O:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", isMemoryReachTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/monitorable/a;->P:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
