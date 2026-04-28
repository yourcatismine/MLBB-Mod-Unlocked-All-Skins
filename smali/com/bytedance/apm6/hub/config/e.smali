.class public Lcom/bytedance/apm6/hub/config/e;
.super Ljava/lang/Object;
.source "FluencyConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm/config/h;


# static fields
.field private static final a:J = 0xfa0L

.field private static final b:J = 0x9c4L

.field private static final c:J = 0x3e8L

.field private static final d:Ljava/lang/String; = "smooth"

.field private static final e:Ljava/lang/String; = "block_monitor_mode"

.field private static final f:Ljava/lang/String; = "block_threshold"

.field private static final g:Ljava/lang/String; = "serious_block_threshold"

.field private static final h:Ljava/lang/String; = "enable_gfx_monitor"

.field private static final i:Ljava/lang/String; = "block_dump_stack_enable"

.field private static final j:Ljava/lang/String; = "enable_upload"

.field private static final k:Ljava/lang/String; = "drop_enable_upload"

.field private static final l:Ljava/lang/String; = "block_enable_upload"

.field private static final m:Ljava/lang/String; = "serious_block_enable_upload"

.field private static final n:Ljava/lang/String; = "slow_method_enable_upload"

.field private static final o:Ljava/lang/String; = "scene_enable_upload"

.field private static final p:Ljava/lang/String; = "atrace_tag"

.field private static final q:Ljava/lang/String; = "enable_trace"

.field private static final r:Ljava/lang/String; = "enable_stack_sampling"

.field private static final s:Ljava/lang/String; = "drop_threshold"

.field private static final t:Ljava/lang/String; = "drop_slow_method_switch"


# instance fields
.field private u:Lcom/bytedance/apm/config/g;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/e$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/e$1;-><init>(Lcom/bytedance/apm6/hub/config/e;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/e;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/e;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p2, "smooth"

    invoke-static {p1, p2}, Lcom/bytedance/apm6/perf/base/a;->parseData(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance p2, Lcom/bytedance/apm/config/g;

    invoke-direct {p2}, Lcom/bytedance/apm/config/g;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    const-string p2, "enable_stack_sampling"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setEnableStackSampling(Z)V

    const-string p2, "enable_trace"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_3

    const/4 p2, 0x1

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setEnableTrace(Z)V

    const-string p2, "atrace_tag"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm/config/g;->setAtraceTag(J)V

    const-string p2, "block_dump_stack_enable"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_4

    const/4 p2, 0x1

    goto :goto_2

    :cond_4
    const/4 p2, 0x0

    :goto_2
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setBlockDumpStackEnable(Z)V

    const-string p2, "enable_gfx_monitor"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_5

    const/4 p2, 0x1

    goto :goto_3

    :cond_5
    const/4 p2, 0x0

    :goto_3
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setEnableGfxMonitor(Z)V

    const-string p2, "block_monitor_mode"

    const/16 v2, 0x3e9

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setBlockMonitorMode(I)V

    const-string p2, "serious_block_enable_upload"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_6

    const/4 p2, 0x1

    goto :goto_4

    :cond_6
    const/4 p2, 0x0

    :goto_4
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setSeriousBlockEnableUpload(Z)V

    const-string p2, "serious_block_threshold"

    const-wide/16 v2, 0xfa0

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm/config/g;->setSeriousBlockThreshold(J)V

    const-string p2, "slow_method_enable_upload"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_7

    const/4 p2, 0x1

    goto :goto_5

    :cond_7
    const/4 p2, 0x0

    :goto_5
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setSlowMethodEnableUpload(Z)V

    const-string p2, "drop_enable_upload"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_8

    const/4 p2, 0x1

    goto :goto_6

    :cond_8
    const/4 p2, 0x0

    :goto_6
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setDropEnableUpload(Z)V

    const-string p2, "enable_upload"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_9

    const/4 p2, 0x1

    goto :goto_7

    :cond_9
    const/4 p2, 0x0

    :goto_7
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm/config/g;->setFpsEnableUpload(Z)V

    const-string p2, "block_threshold"

    const-wide/16 v2, 0x9c4

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm/config/g;->setBlockThreshold(J)V

    const-string p2, "drop_threshold"

    const-wide/16 v2, 0x3e8

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm/config/g;->setSlowMethodDropThreshold(J)V

    const-string p2, "block_enable_upload"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_a

    const/4 v0, 0x1

    :cond_a
    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, v0}, Lcom/bytedance/apm/config/g;->setBlockEnableUpload(Z)V

    const-string p2, "drop_slow_method_switch"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {v0, p2}, Lcom/bytedance/apm/config/g;->setDropSlowMethodSwitch(Z)V

    const-string p2, "scene_enable_upload"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/config/g;->setAllowScene(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/h;->getInstance()Lcom/bytedance/apm/h;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/e;->getConfig()Lcom/bytedance/apm/config/g;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/h;->updateConfig(Lcom/bytedance/apm/config/g;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm/config/g;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/e;->u:Lcom/bytedance/apm/config/g;

    return-object v0
.end method
