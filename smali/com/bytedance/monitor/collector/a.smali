.class public abstract Lcom/bytedance/monitor/collector/a;
.super Ljava/lang/Object;
.source "AbsLooperDispatchListener.java"


# static fields
.field public static cpuTime:J

.field public static uptime:J


# instance fields
.field public volatile isHasDispatchStart:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/a;->isHasDispatchStart:Z

    return-void
.end method


# virtual methods
.method public dispatchEnd(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/a;->isHasDispatchStart:Z

    return-void
.end method

.method public dispatchStart(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/a;->isHasDispatchStart:Z

    return-void
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
