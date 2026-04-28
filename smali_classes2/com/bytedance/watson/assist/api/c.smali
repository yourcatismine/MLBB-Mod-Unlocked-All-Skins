.class public interface abstract Lcom/bytedance/watson/assist/api/c;
.super Ljava/lang/Object;
.source "IAssistStat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/watson/assist/api/c$b;,
        Lcom/bytedance/watson/assist/api/c$a;
    }
.end annotation


# static fields
.field public static final CPU_FREQ_LEVEL_HIGH:I = 0x3

.field public static final CPU_FREQ_LEVEL_LOW:I = 0x0

.field public static final CPU_FREQ_LEVEL_LOW_MID:I = 0x1

.field public static final CPU_FREQ_LEVEL_MAX:I = 0x4

.field public static final CPU_FREQ_LEVEL_MID_HIGH:I = 0x2

.field public static final POWERSAVE_CLOSE:I = 0x0

.field public static final POWERSAVE_OPEN:I = 0x1

.field public static final POWERSAVE_UNKNOW:I = -0x1


# virtual methods
.method public abstract end()V
.end method

.method public abstract getBatteryLevel()I
.end method

.method public abstract getBatteryTemperature()F
.end method

.method public abstract getConfig()Lcom/bytedance/watson/assist/api/a;
.end method

.method public abstract getCpuFactorTag()Lcom/bytedance/watson/assist/api/c$a;
.end method

.method public abstract getCpuHardware()Ljava/lang/String;
.end method

.method public abstract getCurrentThermalStatus()I
.end method

.method public abstract getProcCpuTimeDetail()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getProcCpuUsage()D
.end method

.method public abstract getProcessCpuTimeFreqPercent()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;
.end method

.method public abstract getThreadCpuTimeDetail(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getThreadCpuTimeFreqPercent(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getThreadCpuUsage(I)D
.end method

.method public abstract isCharging()Z
.end method

.method public abstract isCpuAbnormalProcess(F)Z
.end method

.method public abstract isCpuAbnormalThread(I)Z
.end method

.method public abstract isCpuSampleEnvironment()Z
.end method

.method public abstract isPowerSaveMode()I
.end method

.method public abstract refreshCpuStat()V
.end method

.method public abstract start()Lcom/bytedance/watson/assist/api/c;
.end method

.method public abstract test()V
.end method

.method public abstract test(I)V
.end method

.method public abstract updateConfig(Lcom/bytedance/watson/assist/api/a;)V
.end method
