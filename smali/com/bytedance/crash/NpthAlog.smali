.class final Lcom/bytedance/crash/NpthAlog;
.super Ljava/lang/Object;
.source "NpthAlog.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/NpthAlog$1;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthAlog$1;-><init>()V

    invoke-static {v0}, Lcom/bytedance/crash/NpthAlogApi;->a(Ljava/lang/Runnable;)V

    new-instance v0, Lcom/bytedance/crash/NpthAlog$2;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthAlog$2;-><init>()V

    invoke-static {v0}, Lcom/bytedance/crash/NpthAlogApi;->a(Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;)V

    new-instance v0, Lcom/bytedance/crash/NpthAlog$3;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthAlog$3;-><init>()V

    invoke-static {v0}, Lcom/bytedance/crash/NpthAlogApi;->a(Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;)V

    return-void
.end method
