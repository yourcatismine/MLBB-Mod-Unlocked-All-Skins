.class public Lcom/bytedance/apm/internal/a;
.super Ljava/lang/Object;
.source "FunctionSwitcher.java"


# static fields
.field private static volatile a:Z = false

.field private static b:Landroid/content/SharedPreferences; = null

.field private static c:I = 0x0

.field private static d:I = 0x0

.field private static e:J = 0x4018L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAtraceFlags()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/internal/a;->e:J

    return-wide v0
.end method

.method public static getGpuLoadInterval()J
    .locals 4

    sget-object v0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    const-string v3, "monitor_gpu_load"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getGpuLoadWindows()J
    .locals 4

    sget-object v0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    const-string v1, "monitor_gpu_window"

    const-wide/16 v2, 0x3e8

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getMonitorRunMode()I
    .locals 2

    const/high16 v0, -0x20000000

    sget v1, Lcom/bytedance/apm/internal/a;->c:I

    and-int/2addr v0, v1

    ushr-int/lit8 v0, v0, 0x1d

    return v0
.end method

.method public static getSwitch(I)Z
    .locals 1

    sget v0, Lcom/bytedance/apm/internal/a;->c:I

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lcom/bytedance/apm/internal/a;->a:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/internal/a;->a:Z

    sget-object v0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "monitor_switch_config"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    :cond_1
    sget-object p0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    if-eqz p0, :cond_2

    const-string v0, "monitor_switch_config_first_flag"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lcom/bytedance/apm/internal/a;->c:I

    sput p0, Lcom/bytedance/apm/internal/a;->d:I

    sget-object p0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    const-string v0, "monitor_switch_config_atrace_flag"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/internal/a;->e:J

    :cond_2
    return-void
.end method

.method public static saveToSp()V
    .locals 4

    sget-object v0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "monitor_switch_config_first_flag"

    sget v2, Lcom/bytedance/apm/internal/a;->d:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "monitor_switch_config_atrace_flag"

    sget-wide v2, Lcom/bytedance/apm/internal/a;->e:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public static updateAtraceFlags(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/internal/a;->e:J

    return-void
.end method

.method public static updateGpu(JJ)V
    .locals 2

    sget-object v0, Lcom/bytedance/apm/internal/a;->b:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "monitor_gpu_load"

    invoke-interface {v0, v1, p0, p1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "monitor_gpu_window"

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public static updateSwitch(II)V
    .locals 1

    and-int/2addr p1, p0

    sget v0, Lcom/bytedance/apm/internal/a;->d:I

    xor-int/lit8 p0, p0, -0x1

    and-int/2addr p0, v0

    add-int/2addr p1, p0

    sput p1, Lcom/bytedance/apm/internal/a;->d:I

    return-void
.end method

.method public static updateSwitch(IZ)V
    .locals 0

    if-eqz p1, :cond_0

    sget p1, Lcom/bytedance/apm/internal/a;->d:I

    or-int/2addr p0, p1

    sput p0, Lcom/bytedance/apm/internal/a;->d:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/bytedance/apm/internal/a;->d:I

    xor-int/lit8 p0, p0, -0x1

    and-int/2addr p0, p1

    sput p0, Lcom/bytedance/apm/internal/a;->d:I

    :goto_0
    return-void
.end method
