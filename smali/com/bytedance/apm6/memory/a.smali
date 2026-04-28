.class public Lcom/bytedance/apm6/memory/a;
.super Ljava/lang/Object;
.source "ApmMemoryManager.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm6/memory/a;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/memory/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/memory/a;->a:Lcom/bytedance/apm6/memory/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/memory/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/memory/a;->a:Lcom/bytedance/apm6/memory/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm6/memory/a;

    invoke-direct {v1}, Lcom/bytedance/apm6/memory/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm6/memory/a;->a:Lcom/bytedance/apm6/memory/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/memory/a;->a:Lcom/bytedance/apm6/memory/a;

    return-object v0
.end method


# virtual methods
.method public addMemoryDataListener(Lcom/bytedance/apm6/memory/listener/a;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/memory/c;->addMemoryCallBackListener(Lcom/bytedance/apm6/memory/listener/a;)V

    return-void
.end method

.method public removeMemoryDataListener(Lcom/bytedance/apm6/memory/listener/a;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/memory/c;->removeMemoryCallBackListener(Lcom/bytedance/apm6/memory/listener/a;)V

    return-void
.end method
