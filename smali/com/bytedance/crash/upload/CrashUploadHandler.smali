.class public abstract Lcom/bytedance/crash/upload/CrashUploadHandler;
.super Ljava/lang/Object;
.source "CrashUploadHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;
    }
.end annotation


# static fields
.field private static sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/crash/upload/CrashUploadHandler;",
            ">;"
        }
    .end annotation
.end field

.field private static sUploadData:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sUploadEnd:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadEnd:Z

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadData:Ljava/util/LinkedList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/LinkedList;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadData:Ljava/util/LinkedList;

    return-object v0
.end method

.method static afterUploadEnd()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadEnd:Z

    sget-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/CrashUploadHandler;

    :try_start_0
    invoke-virtual {v1}, Lcom/bytedance/crash/upload/CrashUploadHandler;->uploadEnd()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static afterUploadOne(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V
    .locals 2

    new-instance v0, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;

    invoke-direct {v0, p1, p0}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;-><init>(Lorg/json/JSONObject;Lcom/bytedance/crash/CrashType;)V

    sget-object p1, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadData:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    sget-object p1, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/CrashUploadHandler;

    :try_start_0
    invoke-virtual {v1, p0, v0}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static set(Lcom/bytedance/crash/upload/CrashUploadHandler;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sUploadEnd:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/CrashUploadHandler$1;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/upload/CrashUploadHandler$1;-><init>(Lcom/bytedance/crash/upload/CrashUploadHandler;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/bytedance/crash/upload/CrashUploadHandler;->sHandlers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public abstract afterUploadOne(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;)V
.end method

.method public uploadEnd()V
    .locals 0

    return-void
.end method
