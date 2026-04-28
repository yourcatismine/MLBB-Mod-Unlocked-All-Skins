.class public Lcom/bytedance/apm6/consumer/slardar/send/d;
.super Ljava/lang/Object;
.source "LogSender.java"

# interfaces
.implements Lcom/bytedance/apm6/consumer/slardar/weedout/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/consumer/slardar/send/d$a;,
        Lcom/bytedance/apm6/consumer/slardar/send/d$b;
    }
.end annotation


# static fields
.field private static final a:I = 0x7530

.field private static final b:J = 0x1d4c0L

.field private static final c:I = 0xa

.field private static final i:Ljava/lang/String; = "second_log_dir"


# instance fields
.field private d:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/bytedance/apm6/consumer/slardar/send/f;",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/apm6/consumer/slardar/send/d$b;",
            ">;>;"
        }
    .end annotation
.end field

.field private e:Lcom/bytedance/apm6/util/timetask/a;

.field private f:J

.field private g:J

.field private h:J


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->g:J

    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->h:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/consumer/slardar/send/d$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/send/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->g:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/send/d;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->g:J

    return-wide p1
.end method

.method private a()V
    .locals 10

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "trigger send."

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->b()Z

    move-result v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->c()Z

    move-result v0

    :cond_1
    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->d()V

    goto :goto_0

    :cond_2
    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    const-wide/32 v2, 0x1d4c0

    cmp-long v4, v0, v2

    if-gez v4, :cond_3

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->h:J

    const-wide/16 v4, 0x1

    add-long v6, v0, v4

    const-wide/16 v8, 0x7530

    mul-long v6, v6, v8

    iput-wide v6, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->h:J

    :cond_3
    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    iput-wide v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    :cond_4
    :goto_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->d()Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "report log disable"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private a(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/persistent/a;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    :try_start_0
    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getSource()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getSource()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm6/util/d;->deleteFile(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "delete LogFile\'s source File failed. logFile="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getSource()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/consumer/slardar/send/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    return-wide v0
.end method

.method private b()Z
    .locals 15

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/consumer/slardar/send/f;

    iget-object v4, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray()[Ljava/lang/Object;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v6, :cond_4

    aget-object v9, v5, v8

    check-cast v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;

    iget v10, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->b:I

    if-lez v10, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-wide v12, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->c:J

    sub-long/2addr v10, v12

    const-wide/16 v12, 0x0

    cmp-long v14, v10, v12

    if-lez v14, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_4
    const/4 v9, 0x0

    :cond_5
    :goto_2
    if-nez v9, :cond_6

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v5

    if-lez v5, :cond_6

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object v5

    move-object v9, v5

    check-cast v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;

    :cond_6
    if-nez v9, :cond_7

    goto :goto_0

    :cond_7
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_8

    sget-object v5, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v6, "sendMemory"

    invoke-static {v5, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-static {v3}, Lcom/bytedance/apm6/consumer/slardar/send/e;->getInstance(Lcom/bytedance/apm6/consumer/slardar/send/f;)Lcom/bytedance/apm6/consumer/slardar/send/e;

    move-result-object v3

    iget-object v5, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->a:[B

    invoke-virtual {v3, v5}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a([B)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v4, v9}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    iget v4, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->b:I

    add-int/2addr v4, v1

    iput v4, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->b:I

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v4

    iget v5, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->b:I

    invoke-virtual {v4, v5}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a(I)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    add-long/2addr v4, v10

    iput-wide v4, v9, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->c:J

    :goto_3
    if-nez v3, :cond_1

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_a
    return v2
.end method

.method static synthetic c(Lcom/bytedance/apm6/consumer/slardar/send/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a()V

    return-void
.end method

.method private c()Z
    .locals 10

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/g;->getUploadType()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/consumer/slardar/send/f;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v4

    invoke-interface {v3}, Lcom/bytedance/apm6/consumer/slardar/send/f;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v4}, Lcom/bytedance/apm6/util/d;->readFileToByteArray(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v3}, Lcom/bytedance/apm6/consumer/slardar/send/e;->getInstance(Lcom/bytedance/apm6/consumer/slardar/send/f;)Lcom/bytedance/apm6/consumer/slardar/send/e;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a([B)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v5, "sendFile: success"

    invoke-static {v3, v5}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a(Ljava/io/File;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/bytedance/apm6/consumer/slardar/send/a;->b(Ljava/io/File;)Lcom/bytedance/apm6/consumer/slardar/send/a$b;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->getRetryCount()I

    move-result v2

    add-int/2addr v2, v1

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a(I)J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    add-long/2addr v5, v7

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v7

    invoke-virtual {v7, v4, v2, v5, v6}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a(Ljava/io/File;IJ)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_5

    sget-object v7, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "sendfile error retry count:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " nextRetryTime:"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_6
    return v2
.end method

.method private d()V
    .locals 2

    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->h:J

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->f:J

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d$a;->a()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public doWeedOut(J)V
    .locals 7

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/a;->c()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/bytedance/apm6/consumer/slardar/send/a;->c(Ljava/io/File;)J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-gtz v6, :cond_1

    invoke-static {v3}, Lcom/bytedance/apm6/util/d;->deleteFile(Ljava/io/File;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "second_log_dir"

    return-object v0
.end method

.method public getSize()J
    .locals 7

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/a;->c()[Ljava/io/File;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method public init()V
    .locals 7

    new-instance v6, Lcom/bytedance/apm6/consumer/slardar/send/d$1;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x7530

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/consumer/slardar/send/d$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/send/d;JJ)V

    iput-object v6, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public sendLog(Ljava/util/List;I)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/persistent/a;",
            ">;I)V"
        }
    .end annotation

    move-object/from16 v1, p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->g()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v2, "stop collect log"

    invoke-static {v0, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v2, 0x0

    move-wide v5, v2

    move-wide v7, v5

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    invoke-virtual {v2}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalCount()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v5, v3

    invoke-virtual {v2}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalBytes()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v7, v2

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a()Lcom/bytedance/apm6/consumer/slardar/send/b;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-object v11, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->SERVER_DROP:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    invoke-virtual/range {v4 .. v11}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a(JJJLcom/bytedance/apm6/consumer/slardar/send/b$b;)V

    invoke-direct/range {p0 .. p1}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a(Ljava/util/List;)V

    return-void

    :cond_2
    invoke-static/range {p1 .. p2}, Lcom/bytedance/apm6/consumer/slardar/send/g;->serialize(Ljava/util/List;I)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-direct/range {p0 .. p1}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a(Ljava/util/List;)V

    return-void

    :cond_3
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v2

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/apm6/consumer/slardar/send/f;

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bytedance/apm6/consumer/slardar/send/c;->d()Z

    move-result v8

    if-eqz v8, :cond_8

    if-eqz v2, :cond_8

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-static {v7}, Lcom/bytedance/apm/doctor/b;->sendBeginEvent([B)V

    :cond_5
    invoke-static {v6}, Lcom/bytedance/apm6/consumer/slardar/send/e;->getInstance(Lcom/bytedance/apm6/consumer/slardar/send/f;)Lcom/bytedance/apm6/consumer/slardar/send/e;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a([B)Z

    move-result v8

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v9

    if-eqz v9, :cond_7

    if-eqz v5, :cond_6

    invoke-static {v7}, Lcom/bytedance/apm/doctor/b;->sendSuccessEvent([B)V

    goto :goto_2

    :cond_6
    invoke-static {v7}, Lcom/bytedance/apm/doctor/b;->sendFailEvent([B)V

    :cond_7
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, v1, Lcom/bytedance/apm6/consumer/slardar/send/d;->g:J

    or-int/2addr v5, v8

    const/4 v9, 0x1

    const/4 v14, 0x1

    goto :goto_3

    :cond_8
    const/4 v8, 0x0

    const/4 v14, 0x0

    :goto_3
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v9

    if-eqz v9, :cond_9

    sget-object v9, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "sendDirect:isReportLogEnable "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bytedance/apm6/consumer/slardar/send/c;->d()Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, " :sendResult "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    if-nez v8, :cond_d

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v9

    invoke-virtual {v9, v14}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a(I)J

    move-result-wide v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    move v15, v5

    add-long v4, v9, v12

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v8

    invoke-interface {v6}, Lcom/bytedance/apm6/consumer/slardar/send/f;->getName()Ljava/lang/String;

    move-result-object v10

    move-object v9, v7

    move v11, v14

    move/from16 v16, v2

    move-object/from16 v17, v3

    move-wide v2, v12

    move-wide v12, v4

    invoke-virtual/range {v8 .. v13}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a([BLjava/lang/String;IJ)Z

    move-result v8

    goto :goto_4

    :cond_a
    move/from16 v16, v2

    move-object/from16 v17, v3

    move-wide v2, v12

    :goto_4
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v9

    if-eqz v9, :cond_b

    sget-object v9, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "saveFile:Result:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ":isMaiProcess:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, " :"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    if-nez v8, :cond_e

    iget-object v2, v1, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, v1, Lcom/bytedance/apm6/consumer/slardar/send/d;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    goto :goto_5

    :cond_c
    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    new-instance v3, Lcom/bytedance/apm6/consumer/slardar/send/d$b;

    invoke-direct {v3, v7, v14, v4, v5}, Lcom/bytedance/apm6/consumer/slardar/send/d$b;-><init>([BIJ)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :goto_5
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v3

    const/16 v4, 0xa

    if-le v3, v4, :cond_e

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    goto :goto_6

    :cond_d
    move/from16 v16, v2

    move-object/from16 v17, v3

    move v15, v5

    :cond_e
    :goto_6
    move v5, v15

    move/from16 v2, v16

    move-object/from16 v3, v17

    goto/16 :goto_1

    :cond_f
    if-eqz v5, :cond_10

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->d()V

    :cond_10
    invoke-direct/range {p0 .. p1}, Lcom/bytedance/apm6/consumer/slardar/send/d;->a(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v3, "sendLog"

    invoke-static {v2, v3, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_7
    return-void
.end method
