.class final Lcom/ss/android/agilelogger/a$2;
.super Ljava/lang/Object;
.source "ALog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/agilelogger/a;->init(Lcom/ss/android/agilelogger/b;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/Queue;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/Queue;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/a$2;->a:Ljava/util/Queue;

    iput-object p2, p0, Lcom/ss/android/agilelogger/a$2;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/agilelogger/a$2;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$2;->a:Ljava/util/Queue;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/ss/android/agilelogger/a;->a(Ljava/util/Queue;)V

    invoke-static {}, Lcom/ss/android/agilelogger/a;->a()Lcom/ss/android/agilelogger/d;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/android/agilelogger/d;->notifyCacheLogConsumed()V

    :cond_0
    invoke-static {}, Lcom/ss/android/agilelogger/a;->getNativeFuncAddrCallbackList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/agilelogger/INativeFuncAddrCallback;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/android/alog/c;->getLegacyWriteFuncAddr()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lcom/ss/android/agilelogger/INativeFuncAddrCallback;->onNativeFuncReady(J)V

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x3a98

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$2;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/android/agilelogger/a$2;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
