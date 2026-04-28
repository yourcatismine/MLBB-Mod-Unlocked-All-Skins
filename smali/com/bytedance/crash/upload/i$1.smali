.class final Lcom/bytedance/crash/upload/i$1;
.super Ljava/lang/Object;
.source "EnsureReporter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/Throwable;

.field final synthetic g:[Ljava/lang/StackTraceElement;

.field final synthetic h:I

.field final synthetic i:Z

.field final synthetic j:Ljava/lang/String;

.field final synthetic k:Ljava/lang/Object;

.field final synthetic l:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;IZLjava/lang/String;Ljava/lang/Object;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/i$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/upload/i$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/crash/upload/i$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/crash/upload/i$1;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/crash/upload/i$1;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/bytedance/crash/upload/i$1;->f:Ljava/lang/Throwable;

    iput-object p7, p0, Lcom/bytedance/crash/upload/i$1;->g:[Ljava/lang/StackTraceElement;

    iput p8, p0, Lcom/bytedance/crash/upload/i$1;->h:I

    iput-boolean p9, p0, Lcom/bytedance/crash/upload/i$1;->i:Z

    iput-object p10, p0, Lcom/bytedance/crash/upload/i$1;->j:Ljava/lang/String;

    iput-object p11, p0, Lcom/bytedance/crash/upload/i$1;->k:Ljava/lang/Object;

    iput-object p12, p0, Lcom/bytedance/crash/upload/i$1;->l:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "[reportException] "

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/upload/i$1;->a:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/bytedance/crash/upload/i$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/crash/upload/i$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/crash/upload/i$1;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/crash/upload/i$1;->e:Ljava/lang/String;

    invoke-static {v2, v1, v3, v4, v5}, Lcom/bytedance/crash/entity/d;->wrapNativeEnsure(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/bytedance/crash/upload/i$1;->f:Ljava/lang/Throwable;

    if-nez v1, :cond_3

    iget-object v2, p0, Lcom/bytedance/crash/upload/i$1;->g:[Ljava/lang/StackTraceElement;

    if-eqz v2, :cond_2

    array-length v2, v2

    iget v3, p0, Lcom/bytedance/crash/upload/i$1;->h:I

    add-int/lit8 v3, v3, 0x1

    if-gt v2, v3, :cond_3

    :cond_2
    return-void

    :cond_3
    iget-object v2, p0, Lcom/bytedance/crash/upload/i$1;->g:[Ljava/lang/StackTraceElement;

    if-nez v2, :cond_4

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    :cond_4
    iget v1, p0, Lcom/bytedance/crash/upload/i$1;->h:I

    aget-object v3, v2, v1

    if-nez v3, :cond_5

    return-void

    :cond_5
    iget-object v4, p0, Lcom/bytedance/crash/upload/i$1;->f:Ljava/lang/Throwable;

    if-eqz v4, :cond_6

    invoke-static {v4}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_6
    invoke-static {v2, v1}, Lcom/bytedance/crash/upload/i;->a([Ljava/lang/StackTraceElement;I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v4, v1

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-void

    :cond_7
    iget-object v6, p0, Lcom/bytedance/crash/upload/i$1;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/crash/upload/i$1;->c:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/bytedance/crash/upload/i$1;->i:Z

    iget-object v8, p0, Lcom/bytedance/crash/upload/i$1;->j:Ljava/lang/String;

    iget-object v9, p0, Lcom/bytedance/crash/upload/i$1;->e:Ljava/lang/String;

    invoke-static/range {v3 .. v9}, Lcom/bytedance/crash/entity/d;->wrapEnsure(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;

    move-result-object v1

    iget-object v3, p0, Lcom/bytedance/crash/upload/i$1;->k:Ljava/lang/Object;

    if-eqz v3, :cond_8

    const-string v4, "exception_line_num"

    iget-object v5, p0, Lcom/bytedance/crash/upload/i$1;->f:Ljava/lang/Throwable;

    invoke-static {v3, v5, v2}, Lcom/bytedance/crash/entity/c;->getLineNumByToken(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_8
    :goto_1
    iget-object v2, p0, Lcom/bytedance/crash/upload/i$1;->l:Ljava/util/Map;

    invoke-static {v2, v1}, Lcom/bytedance/crash/upload/i;->a(Ljava/util/Map;Lcom/bytedance/crash/entity/d;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/CrashType;->ENSURE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    iget-object v2, p0, Lcom/bytedance/crash/upload/i$1;->k:Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/i$1;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method
