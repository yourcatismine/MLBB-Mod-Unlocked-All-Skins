.class public Lcom/bytedance/monitor/util/thread/inner/b;
.super Ljava/lang/Object;
.source "ApmInnerThreadFactory.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/util/thread/inner/b$a;
    }
.end annotation


# instance fields
.field public final TAG:Ljava/lang/String;

.field private final a:Ljava/lang/String;

.field private b:Lcom/bytedance/monitor/util/thread/f;

.field private c:Lcom/bytedance/monitor/util/thread/inner/b$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/b;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "APM_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/b;->a:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/inner/b$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/util/thread/inner/b;->c:Lcom/bytedance/monitor/util/thread/inner/b$a;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/f;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/util/thread/inner/b;->b:Lcom/bytedance/monitor/util/thread/f;

    return-object p0
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/bytedance/monitor/util/thread/inner/b$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/monitor/util/thread/inner/b$1;-><init>(Lcom/bytedance/monitor/util/thread/inner/b;Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/b;->a:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method public setLogListener(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/b;->b:Lcom/bytedance/monitor/util/thread/f;

    return-void
.end method

.method public setThreadIdCallback(Lcom/bytedance/monitor/util/thread/inner/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/b;->c:Lcom/bytedance/monitor/util/thread/inner/b$a;

    return-void
.end method
