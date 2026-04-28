.class final Lcom/bytedance/crash/anr/m$4;
.super Ljava/lang/Object;
.source "LooperMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/m;->r()V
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
    .locals 2

    :try_start_0
    new-instance v0, Lcom/bytedance/crash/anr/m$4$1;

    const-string v1, "npth-tick"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/crash/anr/m$4$1;-><init>(Lcom/bytedance/crash/anr/m$4;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/m$4$1;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
