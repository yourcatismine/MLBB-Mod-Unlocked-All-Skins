.class final Lcom/bytedance/apm/agent/tracing/a$1;
.super Ljava/lang/Object;
.source "AutoLaunchTraceHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/tracing/a;->launcherActivityOnWindowFocusChangedStart(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/agent/tracing/a;->reportStats()V

    return-void
.end method
