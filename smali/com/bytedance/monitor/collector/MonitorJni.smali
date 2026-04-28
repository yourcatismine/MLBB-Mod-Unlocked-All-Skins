.class public Lcom/bytedance/monitor/collector/MonitorJni;
.super Ljava/lang/Object;
.source "MonitorJni.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native disableBinderHook()V
.end method

.method static native doCloseLockStackTrace()V
.end method

.method static native doCollect()V
.end method

.method static native doDestroy()V
.end method

.method static native doDisableAtrace()V
.end method

.method static native doDumpAtrace()Ljava/lang/String;
.end method

.method static native doDumpAtraceRange(JJ)Ljava/lang/String;
.end method

.method static native doDumpAtraceRangeToALog(JJ)V
.end method

.method static native doEnableAtrace(IJ)V
.end method

.method static native doEnableLock()V
.end method

.method static native doGetCpuTime(I)J
.end method

.method static native doGetSchedInfo(I)Ljava/lang/String;
.end method

.method static native doInit()V
.end method

.method static native doOpenLockStackTrace()V
.end method

.method static native doStart()V
.end method

.method static native doStop()V
.end method

.method static native dumpProcInfoTimeRangeToALog(JJ)V
.end method

.method static native enableBinderHook()V
.end method

.method static native getProcInfoTimeRange(JJ)Ljava/lang/String;
.end method

.method static native getProcInfos()Ljava/lang/String;
.end method

.method static native keepProcHyperOpen(Z)V
.end method

.method static native setAlogInstance(J)V
.end method

.method static native setBufferSize(I)V
.end method

.method static native startHyperMonitor()V
.end method

.method static native stopHyperMonitor()V
.end method
