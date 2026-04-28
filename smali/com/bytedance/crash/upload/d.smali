.class public final Lcom/bytedance/crash/upload/d;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/upload/d$a;,
        Lcom/bytedance/crash/upload/d$b;
    }
.end annotation


# static fields
.field private static volatile c:Lcom/bytedance/crash/upload/d; = null

.field private static final f:I = 0x0

.field private static final g:Ljava/lang/String; = "upload_crash_crash"

.field private static m:Ljava/io/File;


# instance fields
.field private a:I

.field private final b:Landroid/content/Context;

.field private final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private e:I

.field private h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;"
        }
    .end annotation
.end field

.field private volatile i:Z

.field private final j:Ljava/lang/Runnable;

.field private final k:Ljava/lang/Runnable;

.field private final l:Ljava/lang/Runnable;

.field private n:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/crash/upload/d;->e:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/crash/upload/d;->a:I

    new-instance v0, Lcom/bytedance/crash/upload/d$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/d$1;-><init>(Lcom/bytedance/crash/upload/d;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d;->j:Ljava/lang/Runnable;

    new-instance v0, Lcom/bytedance/crash/upload/d$2;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/d$2;-><init>(Lcom/bytedance/crash/upload/d;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d;->k:Ljava/lang/Runnable;

    new-instance v0, Lcom/bytedance/crash/upload/d$3;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/d$3;-><init>(Lcom/bytedance/crash/upload/d;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d;->l:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    return-void
.end method

.method private a(Ljava/io/File;Lcom/bytedance/crash/CrashType;Ljava/lang/String;JJ)Lcom/bytedance/crash/entity/g;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_2

    :cond_0
    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    if-ne p2, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz p2, :cond_4

    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    if-ne p2, v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/m;->repackJavaCrashFile(Ljava/io/File;Lcom/bytedance/crash/CrashType;)Lcom/bytedance/crash/entity/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/g;->getUploadBody()Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_3

    const-string v2, "crash_time"

    invoke-virtual {p2, v2, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p4, "app_start_time"

    invoke-virtual {p2, p4, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v1, p3, p1}, Lcom/bytedance/crash/upload/d;->repackBodyFinally(Lorg/json/JSONObject;ZLjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/entity/g;->setUploadBody(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :cond_3
    :try_start_2
    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_2

    :cond_4
    :goto_1
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/m;->readCrashFile(Ljava/lang/String;)Lcom/bytedance/crash/entity/g;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_0
    move-exception p2

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p1

    const-string p3, "NPTH_CATCH"

    invoke-virtual {p1, p3, p2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catchall_1
    :goto_2
    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/d;Ljava/util/HashMap;)Ljava/util/HashMap;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    return-object p1
.end method

.method private a(Lcom/bytedance/crash/nativecrash/e;)Lorg/json/JSONObject;
    .locals 2

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->isUsable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    return-object v1

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->checkCrashFilter()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    return-object v1

    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->repackIncompleteNativeCrash()Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    :try_start_0
    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/d;->b(Ljava/util/HashMap;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/d;->a(Ljava/util/HashMap;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-static {v0}, Lcom/bytedance/crash/upload/d;->scanJavaCrashlog(Ljava/util/HashMap;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/d;->c(Ljava/util/HashMap;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-static {v0}, Lcom/bytedance/crash/upload/d;->scanNativeCrashlog(Ljava/util/HashMap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;)V
    .locals 14

    move-object/from16 v12, p3

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, v12}, Lcom/bytedance/crash/runtime/c;->b(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/CrashCallbackEx;

    const/4 v1, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v11}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    move v0, p1

    invoke-static {v12, p1}, Lcom/bytedance/crash/upload/t;->a(Lcom/bytedance/crash/CrashType;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/bytedance/crash/CrashCallbackEx;[Ljava/lang/String;)V
    .locals 22

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/io/File;

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/bytedance/crash/constants/a;->NATIVE_CRASH_LOG_DIR:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    const-string v3, "scanNativeCrash begin"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    if-eqz v2, :cond_9

    array-length v3, v2

    if-nez v3, :cond_0

    goto/16 :goto_5

    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    array-length v6, v2

    if-ge v5, v6, :cond_5

    const/16 v6, 0x32

    if-ge v5, v6, :cond_5

    aget-object v6, v2, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dir:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-static {v6}, Lcom/bytedance/crash/runtime/g;->isDuplicated(Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "G"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    if-eqz p2, :cond_2

    new-instance v8, Ljava/util/HashSet;

    invoke-static/range {p2 .. p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "drop uuid:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "create CrashOneStart uuid:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v8, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {v8, v7}, Lcom/bytedance/crash/upload/d$b;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v8, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    new-instance v8, Lcom/bytedance/crash/upload/d$a;

    sget-object v9, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-direct {v8, v6, v9}, Lcom/bytedance/crash/upload/d$a;-><init>(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    :goto_1
    const-string v6, "duplicated"

    invoke-static {v6}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :cond_4
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    new-array v5, v2, [Lcom/bytedance/crash/upload/d$b;

    invoke-interface {v3, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v3, Lcom/bytedance/crash/upload/d$4;

    invoke-direct {v3}, Lcom/bytedance/crash/upload/d$4;-><init>()V

    invoke-static {v5, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->loadLibrary()Z

    new-instance v3, Lcom/bytedance/crash/nativecrash/e;

    move-object/from16 v6, p0

    invoke-direct {v3, v6}, Lcom/bytedance/crash/nativecrash/e;-><init>(Landroid/content/Context;)V

    :goto_3
    if-ge v4, v2, :cond_8

    const/4 v6, 0x5

    if-ge v4, v6, :cond_8

    aget-object v6, v5, v4

    iget-object v6, v6, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/crash/upload/d$a;

    iget-object v8, v7, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "parse CrashInfo dir="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-virtual {v3, v8}, Lcom/bytedance/crash/nativecrash/e;->setCurrentCrashPath(Ljava/io/File;)V

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->getStartTime()J

    move-result-wide v14

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->a()J

    move-result-wide v16

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->b()Ljava/lang/String;

    move-result-object v18

    if-eqz p1, :cond_6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "notifyNativeCrash: begin startTime="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const/4 v11, 0x1

    iget-object v12, v7, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    sget-object v13, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v21}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "notifyNativeCrash: end cost="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    sub-long/2addr v10, v8

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "scanNativeCrash cost:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v2, v0

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    goto :goto_6

    :cond_9
    :goto_5
    const-string v0, "no native crash"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_6
    return-void
.end method

.method private a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/nativecrash/e;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    aget-object v1, p2, v0

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p1, v1, p3}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    :cond_0
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Lcom/bytedance/crash/upload/d$b;)V
    .locals 2

    iget-boolean v0, p1, Lcom/bytedance/crash/upload/d$b;->i:Z

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lcom/bytedance/crash/upload/d$b;->p:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v1, p1, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    iget-object p1, p1, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getCoreDumpFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_0
    return-void
.end method

.method private a(Lcom/bytedance/crash/upload/d$b;ZLcom/bytedance/crash/runtime/g;)V
    .locals 32

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p3

    const-string v14, "launch_scan"

    const-string v15, "upload_scene"

    const-string v10, "crash_thread_name"

    const-string v9, "has_exit_info"

    const-string v7, "has_kill_info"

    const-string v8, "NPTH_CATCH"

    const-string v5, "aid"

    const-string v6, "filters"

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    if-nez v0, :cond_1

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    iput-object v0, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    :cond_1
    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/bytedance/crash/upload/d$a;

    :try_start_0
    iget-object v3, v4, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    iget-object v2, v4, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    :try_start_1
    iget-wide v5, v4, Lcom/bytedance/crash/upload/d$a;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    :try_start_2
    iget-wide v7, v4, Lcom/bytedance/crash/upload/d$a;->b:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    move-object/from16 v1, p0

    move-object/from16 v21, v2

    move-object v2, v3

    move-object/from16 v22, v3

    move-object/from16 v3, v21

    move-object/from16 v23, v14

    move-object v14, v4

    move-object v4, v0

    move-object/from16 v24, v15

    move-object/from16 v25, v17

    move-object/from16 v15, v18

    move-object/from16 v17, v10

    move-object/from16 v10, v19

    move-object/from16 v26, v20

    :try_start_3
    invoke-direct/range {v1 .. v8}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;Lcom/bytedance/crash/CrashType;Ljava/lang/String;JJ)Lcom/bytedance/crash/entity/g;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-static/range {v22 .. v22}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_1
    move-object v7, v10

    move-object v6, v15

    move-object/from16 v10, v17

    move-object/from16 v14, v23

    move-object/from16 v15, v24

    move-object/from16 v5, v25

    move-object/from16 v8, v26

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/g;->getUploadBody()Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_3

    invoke-static/range {v22 .. v22}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_1

    :cond_3
    const-string v0, "header"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-static/range {v22 .. v22}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_1

    :cond_4
    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const-string v3, "data"

    const/4 v4, 0x0

    move-object/from16 v8, v21

    if-eq v8, v2, :cond_6

    :try_start_4
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lorg/json/JSONArray;

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v18, v2

    move-object v2, v7

    goto :goto_3

    :cond_6
    :goto_2
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "stack"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v3

    :goto_3
    const/4 v3, 0x1

    if-eqz v13, :cond_7

    const-string v5, "crash_md5"

    const-string v6, "default"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    invoke-static/range {v22 .. v22}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    iput-boolean v3, v14, Lcom/bytedance/crash/upload/d$a;->c:Z

    goto :goto_1

    :cond_7
    const-string v5, "crash_time"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    const-string v5, "process_name"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    iget-boolean v5, v14, Lcom/bytedance/crash/upload/d$a;->f:Z

    if-nez v5, :cond_1a

    iget v5, v11, Lcom/bytedance/crash/upload/d;->a:I

    const/4 v6, 0x5

    if-lt v5, v6, :cond_8

    move-object v13, v8

    move-object/from16 v19, v9

    move-object/from16 v4, v22

    move-object/from16 v21, v24

    move-object/from16 v30, v26

    const/4 v1, 0x1

    move-object/from16 v22, v10

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    goto/16 :goto_10

    :cond_8
    add-int/lit8 v5, v5, 0x1

    iput v5, v11, Lcom/bytedance/crash/upload/d;->a:I

    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/crash/upload/d$b;->a()V

    new-instance v5, Ljava/io/File;

    move-object/from16 v4, v22

    invoke-direct {v5, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v20

    const/16 v21, 0x0

    if-eqz v20, :cond_9

    invoke-static {v5}, Lcom/bytedance/crash/util/m;->tryReadFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_9
    move-object/from16 v5, v21

    :goto_4
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v4, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, "start_uuid"

    iget-object v13, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v2, v15, v6, v13}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "leak_threads_count"

    iget v13, v12, Lcom/bytedance/crash/upload/d$b;->e:I

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v15, v6, v13}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "unknown"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    move-object/from16 v13, v17

    :try_start_5
    invoke-virtual {v2, v13, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v15, v13, v6}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    move-object/from16 v17, v13

    move-object/from16 v13, v23

    move-object/from16 v6, v24

    :try_start_6
    invoke-static {v2, v15, v6, v13}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v11, "no_space"

    move-object/from16 v23, v0

    iget-object v0, v14, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    move-object/from16 v24, v7

    const-string v7, "nospace"

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    const-string v7, "true"

    if-eqz v0, :cond_a

    move-object v0, v7

    goto :goto_5

    :cond_a
    :try_start_7
    const-string v0, "false"

    :goto_5
    invoke-static {v2, v15, v11, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v15, v10, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v15, v9, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v12, v2}, Lcom/bytedance/crash/upload/d$b;->filterBody(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/AppDataCenter;->a(Lorg/json/JSONObject;)V

    iget v0, v12, Lcom/bytedance/crash/upload/d$b;->mPid:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    move-object v11, v9

    move-object/from16 v27, v10

    :try_start_8
    iget-wide v9, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    invoke-static {v0, v9, v10}, Lcom/bytedance/crash/nativecrash/c;->getOneExitInfoStr(IJ)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    const-string v3, "custom"

    if-eqz v0, :cond_c

    :try_start_9
    const-string v9, "exit_info"

    invoke-static {v2, v3, v9, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/c;->filterExitReason(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_c
    iget v0, v12, Lcom/bytedance/crash/upload/d$b;->f:I

    if-ltz v0, :cond_e

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v9, "alog_inited"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_e

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_7

    :cond_d
    const/4 v0, -0x1

    :goto_7
    iput v0, v12, Lcom/bytedance/crash/upload/d$b;->f:I

    :cond_e
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/g;->getUploadBody()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez v8, :cond_11

    new-instance v0, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v7, "_"

    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    const/4 v7, 0x5

    if-ge v0, v7, :cond_11

    :cond_f
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/g;->getUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {v24 .. v24}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->uploadJavaCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {v4}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_10
    move-object v9, v11

    move-object v14, v13

    move-object/from16 v10, v17

    move-object/from16 v5, v25

    move-object/from16 v8, v26

    move-object/from16 v7, v27

    move-object/from16 v11, p0

    move-object/from16 v13, p3

    move-object/from16 v31, v15

    move-object v15, v6

    move-object/from16 v6, v31

    goto/16 :goto_0

    :cond_11
    invoke-static {v4}, Lcom/bytedance/crash/entity/c;->getAllDataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :try_start_a
    new-instance v7, Lorg/json/JSONArray;

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_8

    :catchall_0
    nop

    :goto_8
    const-string v0, "ignore"

    if-nez p2, :cond_12

    :try_start_b
    iget-object v7, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    if-eqz v7, :cond_12

    iget-boolean v7, v14, Lcom/bytedance/crash/upload/d$a;->e:Z

    if-nez v7, :cond_12

    iget-object v7, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    iget-wide v9, v7, Lcom/bytedance/crash/upload/d$a;->a:J
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    move-object/from16 v28, v6

    :try_start_c
    iget-wide v6, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    cmp-long v29, v9, v6

    if-ltz v29, :cond_13

    goto :goto_9

    :cond_12
    move-object/from16 v28, v6

    :goto_9
    iget-object v6, v14, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    if-eqz v6, :cond_14

    :cond_13
    move-object/from16 v6, v23

    move-object/from16 v10, v25

    :try_start_d
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v15, v10, v7}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v7, "has_ignore"

    iget-object v9, v14, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v15, v7, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v0, 0x7da

    invoke-virtual {v6, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    :try_start_e
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v6
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    move-object/from16 v9, v26

    :try_start_f
    invoke-virtual {v6, v9, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v30, v26

    goto/16 :goto_f

    :cond_14
    move-object/from16 v10, v25

    :goto_a
    move-object/from16 v9, v26

    :goto_b
    const-string v0, "notify_jc_cost"

    iget-wide v6, v12, Lcom/bytedance/crash/upload/d$b;->n:J

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v3, v0, v6}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    move-object/from16 v7, p0

    iget-object v0, v7, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v2, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    move-object/from16 v6, v24

    invoke-static {v6, v0}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V

    if-eqz v8, :cond_15

    invoke-virtual {v8}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_15
    const-string v0, "unknown_java"

    :goto_c
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/g;->getUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    new-array v3, v3, [Lcom/bytedance/crash/util/m$b;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move-object/from16 v26, v9

    :try_start_10
    new-instance v9, Lcom/bytedance/crash/util/m$b;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    move-object/from16 v25, v10

    const/4 v10, 0x1

    :try_start_11
    invoke-direct {v9, v4, v10}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 v10, 0x0

    aput-object v9, v3, v10

    new-instance v9, Lcom/bytedance/crash/util/m$b;

    iget-object v10, v7, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v7, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v10, v7}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    const/4 v10, 0x1

    invoke-direct {v9, v7, v10}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v9, v3, v10

    new-instance v7, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object v9

    const/4 v10, 0x0

    invoke-direct {v7, v9, v10}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 v9, 0x2

    aput-object v7, v3, v9

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_16

    goto :goto_d

    :cond_16
    new-instance v7, Lcom/bytedance/crash/util/m$b;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-direct {v7, v9, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    move-object/from16 v21, v7

    :goto_d
    const/4 v5, 0x3

    aput-object v21, v3, v5

    iget-wide v9, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    invoke-static {v9, v10}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object v5

    const/4 v7, 0x4

    aput-object v5, v3, v7

    const-string v5, "alive_pids"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/nativecrash/i;->getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;

    move-result-object v5

    const/4 v7, 0x5

    aput-object v5, v3, v7

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-static {v4}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_17

    invoke-static {v4}, Lcom/bytedance/crash/runtime/g;->markDuplicated(Ljava/io/File;)V

    :cond_17
    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v1, 0x1

    iput-boolean v1, v14, Lcom/bytedance/crash/upload/d$a;->f:Z

    const/4 v2, 0x0

    iget-object v3, v14, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    iget-wide v9, v14, Lcom/bytedance/crash/upload/d$a;->b:J

    iget-wide v4, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    move-object/from16 v1, p0

    move-wide/from16 v19, v4

    move-object v4, v8

    move-object v7, v6

    move-object/from16 v21, v28

    move-wide v5, v9

    move-object v9, v7

    move-object v10, v8

    move-wide/from16 v7, v19

    move-object/from16 v19, v11

    move-object/from16 v30, v26

    move-object v11, v9

    move-object v9, v0

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v22, v27

    move-object v13, v10

    move-object/from16 v10, v18

    :try_start_12
    invoke-direct/range {v1 .. v10}, Lcom/bytedance/crash/upload/d;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;)V

    goto :goto_e

    :cond_18
    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    move-object/from16 v22, v27

    move-object/from16 v21, v28

    move-object v11, v6

    move-object v13, v8

    goto :goto_e

    :cond_19
    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    move-object/from16 v22, v27

    move-object/from16 v21, v28

    const/4 v1, 0x1

    move-object v11, v6

    move-object v13, v8

    iput-boolean v1, v12, Lcom/bytedance/crash/upload/d$b;->p:Z

    :goto_e
    invoke-static {v13, v11}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    move-object/from16 v2, v30

    goto/16 :goto_12

    :catchall_3
    move-exception v0

    move-object/from16 v30, v9

    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    :goto_f
    move-object/from16 v22, v27

    move-object/from16 v21, v28

    move-object/from16 v17, v10

    goto/16 :goto_11

    :catchall_4
    move-exception v0

    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    move-object/from16 v22, v27

    move-object/from16 v21, v28

    goto/16 :goto_11

    :catchall_5
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v19, v11

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    move-object/from16 v22, v27

    goto/16 :goto_11

    :catchall_6
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v19, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v13

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    goto/16 :goto_11

    :catchall_7
    move-exception v0

    move-object/from16 v19, v9

    move-object/from16 v22, v10

    move-object/from16 v21, v24

    move-object/from16 v17, v25

    move-object/from16 v30, v26

    move-object/from16 v24, v13

    goto/16 :goto_11

    :cond_1a
    move-object v13, v8

    move-object/from16 v19, v9

    move-object/from16 v4, v22

    move-object/from16 v21, v24

    move-object/from16 v30, v26

    move-object/from16 v22, v10

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    const/4 v1, 0x1

    :goto_10
    iput-boolean v1, v14, Lcom/bytedance/crash/upload/d$a;->f:Z

    invoke-static {v4}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    const/4 v2, 0x1

    iget-object v3, v14, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    iget-wide v5, v14, Lcom/bytedance/crash/upload/d$a;->b:J

    iget-wide v7, v14, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v9, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    move-object/from16 v1, p0

    move-object v4, v13

    move-object/from16 v10, v18

    invoke-direct/range {v1 .. v10}, Lcom/bytedance/crash/upload/d;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    move-object/from16 v11, p0

    move-object/from16 v13, p3

    move-object v6, v15

    move-object/from16 v5, v17

    move-object/from16 v9, v19

    move-object/from16 v15, v21

    move-object/from16 v7, v22

    move-object/from16 v14, v23

    move-object/from16 v10, v24

    move-object/from16 v8, v30

    goto/16 :goto_0

    :catchall_8
    move-exception v0

    goto :goto_11

    :catchall_9
    move-exception v0

    move-object/from16 v19, v9

    move-object/from16 v22, v10

    move-object/from16 v21, v24

    move-object/from16 v30, v26

    move-object/from16 v24, v17

    move-object/from16 v17, v25

    goto :goto_11

    :catchall_a
    move-exception v0

    move-object/from16 v24, v10

    move-object/from16 v23, v14

    move-object/from16 v21, v15

    move-object/from16 v15, v18

    move-object/from16 v22, v19

    move-object/from16 v30, v20

    move-object v14, v4

    move-object/from16 v19, v9

    goto :goto_11

    :catchall_b
    move-exception v0

    move-object/from16 v22, v7

    move-object/from16 v30, v8

    move-object/from16 v19, v9

    move-object/from16 v24, v10

    move-object/from16 v23, v14

    move-object/from16 v21, v15

    move-object/from16 v15, v18

    move-object v14, v4

    goto :goto_11

    :catchall_c
    move-exception v0

    move-object/from16 v17, v5

    move-object/from16 v22, v7

    move-object/from16 v30, v8

    move-object/from16 v19, v9

    move-object/from16 v24, v10

    move-object/from16 v23, v14

    move-object/from16 v21, v15

    move-object v14, v4

    move-object v15, v6

    :goto_11
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    move-object/from16 v2, v30

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, v14, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_12
    move-object/from16 v11, p0

    move-object/from16 v13, p3

    move-object v8, v2

    move-object v6, v15

    move-object/from16 v5, v17

    move-object/from16 v9, v19

    move-object/from16 v15, v21

    move-object/from16 v7, v22

    move-object/from16 v14, v23

    move-object/from16 v10, v24

    goto/16 :goto_0

    :cond_1b
    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->d()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/d;Lcom/bytedance/crash/upload/d$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/upload/d$b;)V

    return-void
.end method

.method private static a(Ljava/io/File;I)V
    .locals 6

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    array-length v1, v0

    if-gt v1, p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, v0, v2

    add-int/lit8 v3, v3, 0x1

    if-le v3, p1, :cond_1

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method private a(Ljava/util/HashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getExternalFileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "asdawd"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_4

    aget-object v2, v0, v1

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "G"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/upload/d$b;

    if-nez v4, :cond_3

    new-instance v4, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {v4, v3}, Lcom/bytedance/crash/upload/d$b;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    const-string v5, "NPTH_CATCH"

    invoke-virtual {v4, v5, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method private a(Z)V
    .locals 10

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getAsanNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_7

    array-length v0, v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v0, Lcom/bytedance/crash/nativecrash/e;

    iget-object v1, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/crash/nativecrash/e;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getAsanNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {p0, v0, v2, v1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V

    iget-object v2, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    const/4 v3, 0x0

    :goto_0
    array-length v5, v2

    if-ge v3, v5, :cond_7

    const/4 v5, 0x5

    if-ge v3, v5, :cond_7

    iget-object v5, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v5, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v6}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    invoke-direct {p0, v0, v6, v5}, Lcom/bytedance/crash/upload/d;->b(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_1

    const/4 v5, 0x0

    :goto_1
    iget-object v6, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    iget-object v6, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    iget-object v7, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v7}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    invoke-direct {p0, v0, v6, v7, p1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/io/File;Z)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_5

    const/4 v6, 0x0

    :goto_2
    iget-object v7, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_4

    const/4 v7, 0x0

    :goto_3
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iget-object v9, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    iget-object v5, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_5

    const/4 v5, 0x0

    :goto_4
    iget-object v6, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    iget-object v6, p0, Lcom/bytedance/crash/upload/d;->d:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    iget-object v7, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v7}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    invoke-direct {p0, v0, v6, v7, p1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/io/File;Z)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_6
    :goto_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_7

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    iget-object v3, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {p0, v0, v2, v3, p1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/io/File;Z)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_7
    :goto_6
    return-void
.end method

.method private a(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/io/File;Z)Z
    .locals 2

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getUUID()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/bytedance/crash/nativecrash/e;->setCurrentAsanCrashPath(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/nativecrash/e;->setCurrentCrashPath(Ljava/io/File;)V

    iget-object p3, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p3

    if-nez p3, :cond_2

    array-length p3, p3

    if-eqz p3, :cond_5

    :cond_2
    new-instance p3, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p2, p3}, Lcom/bytedance/crash/util/m;->copy(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->packAsanNativeCrash()Lorg/json/JSONObject;

    move-result-object p3

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    if-eqz p4, :cond_5

    invoke-virtual {p3}, Lorg/json/JSONObject;->length()I

    move-result p4

    if-eqz p4, :cond_5

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashDumpFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p4

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v1

    invoke-virtual {v1, p3, p4, v0}, Lcom/bytedance/crash/upload/f;->uploadAsanReportFile(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-static {p2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {v0}, Lcom/bytedance/crash/runtime/g;->markDuplicated(Ljava/io/File;)V

    goto :goto_1

    :cond_4
    :goto_0
    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    :cond_5
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method private static a(Ljava/io/File;Ljava/lang/String;)Z
    .locals 8

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    sput-object v2, Lcom/bytedance/crash/upload/d;->m:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private a(Ljava/lang/String;)Z
    .locals 7

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNpthConfigDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {v0, p1}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/upload/d;->m:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    div-long/2addr v5, v3

    cmp-long v0, v1, v5

    if-ltz v0, :cond_1

    sub-long/2addr v1, v5

    const-wide/32 v3, 0x93a80

    cmp-long v0, v1, v3

    if-ltz v0, :cond_1

    const-string v0, "cfgclose"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/bytedance/crash/upload/d;->m:Ljava/io/File;

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private static a(Ljava/util/HashMap;Ljava/io/File;Ljava/lang/String;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const-string v0, "G"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const-string v0, "_"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x5

    if-ge v2, v3, :cond_0

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return v1

    :cond_0
    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const/4 v4, 0x4

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x2

    aget-object v7, v0, v6

    const/4 v8, 0x1

    aget-object v0, v0, v8

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, -0x1

    sparse-switch v9, :sswitch_data_0

    :goto_0
    const/4 v6, -0x1

    goto :goto_1

    :sswitch_0
    const-string v6, "cjava"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x3

    goto :goto_1

    :sswitch_1
    const-string v9, "java"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :sswitch_2
    const-string v6, "anr"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x1

    goto :goto_1

    :sswitch_3
    const-string v6, "launch"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v6, 0x0

    :cond_4
    :goto_1
    packed-switch v6, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_2

    :pswitch_0
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    const/4 v1, 0x1

    goto :goto_2

    :pswitch_1
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    goto :goto_2

    :pswitch_2
    sget-object v0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    goto :goto_2

    :pswitch_3
    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    :goto_2
    invoke-virtual {p0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/crash/upload/d$b;

    if-nez v6, :cond_5

    new-instance v6, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {v6, v7}, Lcom/bytedance/crash/upload/d$b;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    new-instance p0, Lcom/bytedance/crash/upload/d$a;

    invoke-direct {p0, p1, v2, v3, v0}, Lcom/bytedance/crash/upload/d$a;-><init>(Ljava/io/File;JLcom/bytedance/crash/CrashType;)V

    iput-wide v4, p0, Lcom/bytedance/crash/upload/d$a;->b:J

    iput-boolean v1, p0, Lcom/bytedance/crash/upload/d$a;->e:Z

    iget-object p1, v6, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    if-eqz p1, :cond_6

    iget-object p1, v6, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    iget-wide v2, p1, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-wide v4, p0, Lcom/bytedance/crash/upload/d$a;->a:J

    cmp-long p1, v2, v4

    if-lez p1, :cond_7

    :cond_6
    if-eqz v0, :cond_7

    sget-object p1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    if-eq v0, p1, :cond_7

    if-nez v1, :cond_7

    const-string p1, "ignore"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7

    iput-object p0, v6, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    :cond_7
    iget-object p1, v6, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v8

    :catchall_0
    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p0

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "err format crashTime:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    const-string p2, "NPTH_CATCH"

    invoke-virtual {p0, p2, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1

    :cond_8
    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return v1

    :sswitch_data_0
    .sparse-switch
        -0x4226dc4d -> :sswitch_3
        0x179e5 -> :sswitch_2
        0x31aa22 -> :sswitch_1
        0x5a4c105 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private b()V
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/d;->i:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->c()V

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->f()Z

    move-result v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/upload/d$b;

    invoke-virtual {v2}, Lcom/bytedance/crash/upload/d$b;->parseNativeFiles()V

    invoke-virtual {v2}, Lcom/bytedance/crash/upload/d$b;->parseExternalFiles()V

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    iput v1, p0, Lcom/bytedance/crash/upload/d;->a:I

    invoke-static {}, Lcom/bytedance/crash/runtime/g;->get()Lcom/bytedance/crash/runtime/g;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {p0, v4, v0, v2}, Lcom/bytedance/crash/upload/d;->b(Lcom/bytedance/crash/upload/d$b;ZLcom/bytedance/crash/runtime/g;)V

    goto :goto_1

    :cond_4
    iput v1, p0, Lcom/bytedance/crash/upload/d;->a:I

    iget-object v3, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {p0, v4, v0, v2}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/upload/d$b;ZLcom/bytedance/crash/runtime/g;)V

    goto :goto_2

    :cond_5
    iput v1, p0, Lcom/bytedance/crash/upload/d;->a:I

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/g;->writeCrashTimesFile()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->c()V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->l:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_6
    :goto_3
    return-void
.end method

.method private b(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/nativecrash/e;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_2

    const/4 v1, 0x5

    if-ge v0, v1, :cond_2

    aget-object v1, p2, v0

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p1, v1, p3}, Lcom/bytedance/crash/upload/d;->b(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "asan_report."

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private b(Lcom/bytedance/crash/upload/d$b;)V
    .locals 23

    move-object/from16 v1, p1

    const-string v2, "NPTH_CATCH"

    iget-object v0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyJavaCrashOnStart: mJavaCrashFiles isEmpty mStartUUID="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/bytedance/crash/upload/d$a;

    :try_start_0
    iget-object v6, v4, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    iget-object v0, v4, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    iget-object v8, v1, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    iget-wide v9, v4, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-wide v11, v4, Lcom/bytedance/crash/upload/d$a;->b:J

    move-object/from16 v5, p0

    move-object v7, v0

    invoke-direct/range {v5 .. v12}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;Lcom/bytedance/crash/CrashType;Ljava/lang/String;JJ)Lcom/bytedance/crash/entity/g;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Lcom/bytedance/crash/entity/g;->getUploadBody()Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    const-string v6, "header"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_4

    goto :goto_0

    :cond_4
    sget-object v6, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v7, "data"

    if-eq v0, v6, :cond_6

    :try_start_1
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/json/JSONArray;

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    :goto_1
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONArray;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v0, "stack"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object/from16 v22, v5

    move-object v5, v0

    move-object/from16 v0, v22

    iget-object v6, v1, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string v6, "process_name"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_7
    iget-object v6, v1, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    :goto_3
    move-object/from16 v18, v6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v6, :cond_8

    :try_start_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v4, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v15, p0

    :try_start_3
    iget-object v7, v15, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v8, v1, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v19, v0

    move-object/from16 v20, v6

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object/from16 v15, p0

    goto :goto_7

    :cond_8
    move-object/from16 v15, p0

    const/4 v0, 0x0

    move-object/from16 v19, v0

    move-object/from16 v20, v19

    :goto_4
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    iget-object v6, v4, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v6}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_5
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/bytedance/crash/CrashCallbackEx;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    const-string v0, "notifyJavaCrashOnStart: begin"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    const/4 v7, 0x1

    iget-object v8, v4, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    iget-object v9, v4, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    iget-wide v10, v4, Lcom/bytedance/crash/upload/d$a;->b:J

    iget-wide v12, v4, Lcom/bytedance/crash/upload/d$a;->a:J

    move-object/from16 v14, v18

    move-object v15, v5

    move-object/from16 v16, v19

    move-object/from16 v17, v20

    invoke-virtual/range {v6 .. v17}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    const-string v0, "notifyJavaCrashOnStart: end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v6

    invoke-virtual {v6, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_6
    move-object/from16 v15, p0

    goto :goto_5

    :catchall_2
    move-exception v0

    :goto_7
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    invoke-virtual {v4, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method private b(Lcom/bytedance/crash/upload/d$b;ZLcom/bytedance/crash/runtime/g;)V
    .locals 29

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p3

    const-string v14, "crash_thread_name"

    const-string v15, "has_exit_info"

    const-string v10, "has_kill_info"

    const-string v9, "aid"

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v7, 0x1

    if-le v0, v7, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    iput-object v0, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    return-void

    :cond_1
    :goto_0
    iget-object v0, v11, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v16

    iget-object v0, v11, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/bytedance/crash/upload/d$b;->m:Ljava/lang/String;

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->b:Lcom/bytedance/crash/upload/d$a;

    iput-object v0, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    new-instance v8, Lcom/bytedance/crash/nativecrash/e;

    iget-object v0, v11, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-direct {v8, v0}, Lcom/bytedance/crash/nativecrash/e;-><init>(Landroid/content/Context;)V

    iget-object v0, v12, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/upload/d$a;

    iget-object v5, v0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    :try_start_0
    invoke-virtual {v8, v5}, Lcom/bytedance/crash/nativecrash/e;->setCurrentCrashPath(Ljava/io/File;)V

    invoke-direct {v11, v8}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1b

    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_10

    :cond_2
    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "crash_time"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v3, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "process_name"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    :cond_3
    if-nez p2, :cond_5

    iget-object v3, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    if-eqz v3, :cond_4

    iget-boolean v3, v12, Lcom/bytedance/crash/upload/d$b;->d:Z

    if-nez v3, :cond_5

    iget-object v3, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    iget-wide v3, v3, Lcom/bytedance/crash/upload/d$a;->a:J

    cmp-long v18, v1, v3

    if-gez v18, :cond_5

    :cond_4
    iput-object v0, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    :cond_5
    if-eqz v13, :cond_6

    const-string v3, "default"

    invoke-virtual {v13, v3}, Lcom/bytedance/crash/runtime/g;->canUpload(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v8}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    iput-boolean v7, v0, Lcom/bytedance/crash/upload/d$a;->c:Z

    goto :goto_1

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/crash/upload/d$b;->a()V

    iput-boolean v7, v12, Lcom/bytedance/crash/upload/d$b;->d:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    move-object/from16 v26, v8

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v12, Lcom/bytedance/crash/upload/d$b;->q:Ljava/lang/String;

    invoke-static {v6}, Lcom/bytedance/crash/nativecrash/e;->checkIsForkCrash(Lorg/json/JSONObject;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v4, 0x0

    const-string v8, "filters"

    if-eqz v3, :cond_8

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableUploadForkCrash()Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "header"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v8, v9, v7}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const v7, 0x78793fd9

    invoke-virtual {v3, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iput-boolean v4, v12, Lcom/bytedance/crash/upload/d$b;->d:Z

    iget-object v3, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    if-ne v3, v0, :cond_7

    const/4 v3, 0x0

    iput-object v3, v12, Lcom/bytedance/crash/upload/d$b;->c:Lcom/bytedance/crash/upload/d$a;

    goto :goto_2

    :cond_7
    const/4 v3, 0x0

    :goto_2
    invoke-static {}, Lcom/bytedance/crash/runtime/m;->get()Lcom/bytedance/crash/MonitorCrash;

    move-result-object v7

    const-string v3, "enable_fork_crash"

    invoke-static {v7, v3}, Lcom/bytedance/crash/runtime/b;->getServiceNameSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-static {v5}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    move-object/from16 v8, v26

    goto/16 :goto_14

    :cond_8
    iget-boolean v3, v0, Lcom/bytedance/crash/upload/d$a;->f:Z

    if-nez v3, :cond_19

    iget v3, v11, Lcom/bytedance/crash/upload/d;->a:I

    const/4 v7, 0x5

    if-lt v3, v7, :cond_9

    goto/16 :goto_f

    :cond_9
    add-int/lit8 v3, v3, 0x1

    iput v3, v11, Lcom/bytedance/crash/upload/d;->a:I

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->tryReadFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_a
    const/4 v3, 0x0

    :goto_3
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v5, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "start_uuid"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-object/from16 v27, v9

    :try_start_3
    iget-object v9, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v6, v8, v4, v9}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "unknown"

    invoke-virtual {v6, v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v8, v14, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/entity/e;->getBytestCoreInfoFlag()Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const-string v9, "false"

    const-string v13, "coredump_bytest"

    move-object/from16 v28, v14

    const-string v14, "true"

    if-eqz v4, :cond_b

    :try_start_4
    invoke-static {v6, v8, v13, v14}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_b
    invoke-static {v6, v8, v13, v9}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_4
    if-eqz v3, :cond_c

    const/4 v4, 0x1

    goto :goto_5

    :cond_c
    const/4 v4, 0x0

    :goto_5
    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v8, v10, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v8, v15, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v12, v6}, Lcom/bytedance/crash/upload/d$b;->filterBody(Lorg/json/JSONObject;)V

    iget v4, v12, Lcom/bytedance/crash/upload/d$b;->mPid:I

    move-wide/from16 v24, v1

    iget-wide v1, v0, Lcom/bytedance/crash/upload/d$a;->a:J

    invoke-static {v4, v1, v2}, Lcom/bytedance/crash/nativecrash/c;->getOneExitInfoStr(IJ)Ljava/lang/String;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-string v2, "custom"

    if-eqz v1, :cond_d

    :try_start_5
    const-string v4, "exit_info"

    invoke-static {v6, v2, v4, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1, v6}, Lcom/bytedance/crash/util/c;->filterExitReason(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_d
    iget v1, v12, Lcom/bytedance/crash/upload/d$b;->f:I

    if-ltz v1, :cond_f

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "alog_inited"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_6

    :cond_e
    const/4 v1, -0x1

    :goto_6
    iput v1, v12, Lcom/bytedance/crash/upload/d$b;->f:I

    :cond_f
    const-string v1, "notify_ne_cost"

    move-object v7, v3

    iget-wide v3, v12, Lcom/bytedance/crash/upload/d$b;->o:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v2, v1, v3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v16, :cond_18

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->CONFIG_FILE:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const-string v3, "coredump_send_cfg_valid"

    const-string v4, "coredump_cfg_update"

    if-eqz v2, :cond_10

    :try_start_6
    invoke-static {v6, v8, v3, v14}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v13, 0x1388

    cmp-long v3, v1, v13

    invoke-static {}, Lcom/bytedance/crash/upload/a;->updateWhenCrash()V

    const-string v1, "upload config"

    invoke-static {v6, v8, v4, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_7

    :cond_10
    const-string v1, "config not exist"

    invoke-static {v6, v8, v4, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v6, v8, v3, v9}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/upload/a;->updateWhenCrash()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_7
    move-object/from16 v9, v26

    :try_start_7
    invoke-virtual {v9, v6}, Lcom/bytedance/crash/nativecrash/e;->checkAndUpload(Lorg/json/JSONObject;)V

    new-instance v1, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-direct {v1, v6, v2}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;-><init>(Lorg/json/JSONObject;Lcom/bytedance/crash/CrashType;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v2

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;->getAppStartTime()J

    move-result-wide v3

    const-wide/16 v13, -0x1

    cmp-long v18, v3, v13

    if-nez v18, :cond_11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    goto :goto_8

    :cond_11
    invoke-virtual {v1}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;->getAppStartTime()J

    move-result-wide v3

    :goto_8
    invoke-virtual {v2, v3, v4}, Lcom/bytedance/crash/runtime/q;->readAllData(J)Lorg/json/JSONArray;

    new-instance v1, Ljava/io/File;

    const-string v2, "minidump"

    invoke-direct {v1, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "has_minidump"

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v8, v2, v3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v18

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_12

    move-object/from16 v20, v1

    goto :goto_9

    :cond_12
    const/16 v20, 0x0

    :goto_9
    iget-object v1, v11, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v2, v12, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v22

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/16 v23, 0x0

    goto :goto_a

    :cond_13
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v23, v1

    :goto_a
    move-object/from16 v19, v6

    move-object/from16 v21, v5

    invoke-virtual/range {v18 .. v25}, Lcom/bytedance/crash/upload/f;->b(Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;J)Lcom/bytedance/crash/upload/p;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_17

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getExternalFileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/coredump.zip"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_14
    invoke-virtual {v9}, Lcom/bytedance/crash/nativecrash/e;->remove()Z

    move-result v2

    if-nez v2, :cond_15

    invoke-static {v5}, Lcom/bytedance/crash/runtime/g;->markDuplicated(Ljava/io/File;)V

    :cond_15
    invoke-virtual {v1}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v7, 0x1

    iput-boolean v7, v0, Lcom/bytedance/crash/upload/d$a;->f:Z

    invoke-virtual {v9}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v13

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    sget-object v4, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    iget-wide v7, v12, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    iget-wide v0, v0, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v14, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-wide/from16 v18, v0

    move-object/from16 v1, p0

    move-object/from16 v20, v5

    move-object v0, v6

    move-wide v5, v7

    move-object/from16 v21, v9

    const/4 v9, 0x1

    move-wide/from16 v7, v18

    move-object/from16 v18, v27

    move-object v9, v14

    move-object v14, v10

    move-object v10, v13

    :try_start_8
    invoke-direct/range {v1 .. v10}, Lcom/bytedance/crash/upload/d;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_b

    :catchall_0
    move-exception v0

    goto :goto_e

    :cond_16
    move-object/from16 v20, v5

    move-object v0, v6

    move-object/from16 v21, v9

    move-object v14, v10

    move-object/from16 v18, v27

    :goto_b
    const/4 v13, 0x1

    goto :goto_c

    :cond_17
    move-object/from16 v20, v5

    move-object v0, v6

    move-object/from16 v21, v9

    move-object v14, v10

    move-object/from16 v18, v27

    const/4 v13, 0x1

    :try_start_9
    iput-boolean v13, v12, Lcom/bytedance/crash/upload/d$b;->p:Z

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 v20, v5

    move-object/from16 v21, v9

    move-object v14, v10

    goto :goto_d

    :cond_18
    move-object/from16 v20, v5

    move-object v0, v6

    move-object v14, v10

    move-object/from16 v21, v26

    move-object/from16 v18, v27

    const/4 v13, 0x1

    iput-boolean v13, v12, Lcom/bytedance/crash/upload/d$b;->i:Z

    :goto_c
    sget-object v1, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-static {v1, v0}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    goto/16 :goto_13

    :catchall_2
    move-exception v0

    move-object/from16 v20, v5

    move-object v14, v10

    move-object/from16 v21, v26

    :goto_d
    move-object/from16 v18, v27

    :goto_e
    const/4 v13, 0x1

    goto/16 :goto_12

    :catchall_3
    move-exception v0

    move-object/from16 v20, v5

    move-object/from16 v28, v14

    move-object/from16 v21, v26

    move-object/from16 v18, v27

    goto :goto_11

    :cond_19
    :goto_f
    move-object/from16 v20, v5

    move-object/from16 v18, v9

    move-object/from16 v28, v14

    move-object/from16 v21, v26

    const/4 v13, 0x1

    move-object v14, v10

    iput-boolean v13, v0, Lcom/bytedance/crash/upload/d$a;->f:Z

    iget-object v1, v0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-virtual/range {v21 .. v21}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {v21 .. v21}, Lcom/bytedance/crash/nativecrash/e;->getStartTime()J

    move-result-wide v5

    const/4 v2, 0x1

    iget-object v3, v0, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    sget-object v4, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    iget-wide v7, v0, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v9, v12, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v10}, Lcom/bytedance/crash/upload/d;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    :catchall_4
    move-exception v0

    move-object/from16 v20, v5

    move-object/from16 v18, v9

    move-object/from16 v28, v14

    move-object/from16 v21, v26

    goto :goto_11

    :cond_1a
    move-object/from16 v21, v8

    move-object/from16 v18, v9

    move-object/from16 v28, v14

    const/4 v13, 0x1

    move-object v14, v10

    goto :goto_13

    :cond_1b
    :goto_10
    move-object/from16 v20, v5

    move-object/from16 v21, v8

    move-object/from16 v18, v9

    move-object/from16 v28, v14

    const/4 v13, 0x1

    move-object v14, v10

    invoke-virtual/range {v21 .. v21}, Lcom/bytedance/crash/nativecrash/e;->remove()Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_13

    :catchall_5
    move-exception v0

    goto :goto_12

    :catchall_6
    move-exception v0

    move-object/from16 v20, v5

    move-object/from16 v21, v8

    move-object/from16 v18, v9

    move-object/from16 v28, v14

    :goto_11
    const/4 v13, 0x1

    move-object v14, v10

    :goto_12
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static/range {v20 .. v20}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_13
    move-object/from16 v13, p3

    move-object v10, v14

    move-object/from16 v9, v18

    move-object/from16 v8, v21

    move-object/from16 v14, v28

    :goto_14
    const/4 v7, 0x1

    goto/16 :goto_1

    :cond_1c
    return-void
.end method

.method static synthetic b(Lcom/bytedance/crash/upload/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->b()V

    return-void
.end method

.method private b(Ljava/util/HashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getExternalFileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_5

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_5

    aget-object v2, v0, v1

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "asdawd"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "G"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/upload/d$b;

    if-nez v4, :cond_4

    new-instance v4, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {v4, v3}, Lcom/bytedance/crash/upload/d$b;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    const-string v5, "NPTH_CATCH"

    invoke-virtual {v4, v5, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method static synthetic c(Lcom/bytedance/crash/upload/d;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    return-object p0
.end method

.method private c()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d;->i:Z

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setUploadEnd()V

    invoke-static {}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadEnd()V

    return-void
.end method

.method private c(Lcom/bytedance/crash/upload/d$b;)V
    .locals 27

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "NPTH_CATCH"

    iget-object v3, v0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "notifyNativeCrashOnStart: mNativeCrashFile isEmpty, mStartUUID="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance v3, Lcom/bytedance/crash/nativecrash/e;

    iget-object v4, v1, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/bytedance/crash/nativecrash/e;-><init>(Landroid/content/Context;)V

    iget-object v0, v0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/bytedance/crash/upload/d$a;

    iget-object v0, v5, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "notifyNativeCrashOnStart: dir="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    :try_start_0
    invoke-virtual {v3, v0}, Lcom/bytedance/crash/nativecrash/e;->setCurrentCrashPath(Ljava/io/File;)V

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->getStartTime()J

    move-result-wide v19

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->a()J

    move-result-wide v21

    invoke-virtual {v3}, Lcom/bytedance/crash/nativecrash/e;->b()Ljava/lang/String;

    move-result-object v23

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v5, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v1, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    iget-object v8, v5, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v5, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    invoke-static {v7}, Lcom/bytedance/crash/util/u;->getCoreDumpFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {v1, v3}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/nativecrash/e;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v7

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    move-object/from16 v24, v7

    move-object/from16 v25, v24

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v7, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v7}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_2
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/bytedance/crash/CrashCallbackEx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v0, "notifyNativeCrashOnStart: begin"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    const/4 v8, 0x1

    iget-object v9, v5, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    sget-object v10, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    move-wide/from16 v11, v19

    move-wide/from16 v13, v21

    move-object/from16 v15, v23

    move-object/from16 v16, v6

    move-object/from16 v17, v25

    move-object/from16 v18, v24

    invoke-virtual/range {v7 .. v18}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    const-string v0, "notifyNativeCrashOnStart: end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v7

    invoke-virtual {v7, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v5

    invoke-virtual {v5, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private c(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getSimpleCrashPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method static synthetic d(Lcom/bytedance/crash/upload/d;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    return-object p0
.end method

.method private d()V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/d;->i:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->b()V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d;->j:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method private d(Lcom/bytedance/crash/upload/d$b;)Z
    .locals 0

    iget-object p1, p1, Lcom/bytedance/crash/upload/d$b;->q:Ljava/lang/String;

    const/4 p1, 0x0

    return p1
.end method

.method private static e()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getGwpAsanLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "gwpfile"

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    return v0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private f()Z
    .locals 4

    iget v0, p0, Lcom/bytedance/crash/upload/d;->e:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->isInited()Z

    move-result v0

    if-nez v0, :cond_0

    iput v2, p0, Lcom/bytedance/crash/upload/d;->e:I

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableUploadCrashCrash()Z

    move-result v0

    if-eqz v0, :cond_1

    iput v3, p0, Lcom/bytedance/crash/upload/d;->e:I

    goto :goto_0

    :cond_1
    iput v2, p0, Lcom/bytedance/crash/upload/d;->e:I

    :cond_2
    :goto_0
    iget v0, p0, Lcom/bytedance/crash/upload/d;->e:I

    if-ne v0, v3, :cond_3

    const/4 v2, 0x1

    :cond_3
    return v2
.end method

.method private g()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getALogCrashFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method public static getInst()Lcom/bytedance/crash/upload/d;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/upload/d;->c:Lcom/bytedance/crash/upload/d;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/upload/d;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/upload/d;->c:Lcom/bytedance/crash/upload/d;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/upload/d;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/crash/upload/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/crash/upload/d;->c:Lcom/bytedance/crash/upload/d;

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
    sget-object v0, Lcom/bytedance/crash/upload/d;->c:Lcom/bytedance/crash/upload/d;

    return-object v0
.end method

.method private h()V
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0}, Lcom/bytedance/crash/anr/k;->a(I)V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getGwpHookMonitorPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->GwpAsanUploadReport(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->nativeHeapUploadAll()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/i;->uploadAll(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->c()V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->d()V

    return-void
.end method

.method private i()V
    .locals 6

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/d;->n:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$b;

    if-eqz v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-direct {p0, v1}, Lcom/bytedance/crash/upload/d;->c(Lcom/bytedance/crash/upload/d$b;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, v1, Lcom/bytedance/crash/upload/d$b;->o:J

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v1

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_4

    :cond_3
    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    :cond_4
    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$b;

    if-eqz v1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-direct {p0, v1}, Lcom/bytedance/crash/upload/d;->b(Lcom/bytedance/crash/upload/d$b;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, v1, Lcom/bytedance/crash/upload/d$b;->n:J

    goto :goto_1

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d;->n:Z

    :cond_7
    :goto_2
    return-void
.end method

.method public static repackBodyFinally(Lorg/json/JSONObject;ZLjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    const-string v0, "header"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_1
    :goto_0
    const-string v2, "sdk_version_name"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    const-string v2, "3.1.6-rc.68-g.oversea"

    :cond_2
    const-string v3, "filters"

    const-string v4, "sdk_version"

    invoke-static {p0, v3, v4, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "logcat"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/m;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {p2}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {p0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string p2, "has_dump"

    const-string v2, "true"

    invoke-static {p0, v3, p2, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->is64BitDevice()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_64_devices"

    invoke-static {p0, v3, v5, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_64_runtime"

    invoke-static {p0, v3, v5, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->isX86Device()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_x86_devices"

    invoke-static {p0, v3, v5, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->checkRoot()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_root"

    invoke-static {p0, v3, v5, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/util/ab;->isHarmonyOs()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_hm_os"

    invoke-static {p0, v3, v5, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "kernel_version"

    invoke-static {}, Lcom/bytedance/crash/util/o;->getKernelVersion()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v3, v4, v5}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/launch/a;->getDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "launch_did"

    invoke-virtual {p0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "crash_uuid"

    invoke-virtual {p0, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "jiffy"

    invoke-static {}, Lcom/bytedance/crash/runtime/o$a;->getJiffyMills()J

    move-result-wide v4

    invoke-virtual {p0, p3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "storage"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/af;->getStorageData(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/bytedance/crash/entity/b;->setStorageInfo(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :cond_4
    invoke-static {v1}, Lcom/bytedance/crash/entity/Header;->hasParamsErrInfo(Lorg/json/JSONObject;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "params_err"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, v3, p2, p3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    invoke-static {p0}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    if-eqz p1, :cond_7

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "event_type"

    const-string p3, "start_crash"

    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "data"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_6

    const-string v2, "stack"

    invoke-virtual {p0, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p3, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p1

    :cond_7
    const-string p1, "isJava"

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object p0
.end method

.method public static scanJavaCrashlog(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/bytedance/crash/upload/d;->scanJavaCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    return-void
.end method

.method public static scanJavaCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;",
            "Ljava/io/FilenameFilter;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_6

    aget-object v1, p1, v0

    :try_start_0
    invoke-static {v1}, Lcom/bytedance/crash/runtime/g;->isDuplicated(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_2

    :cond_2
    invoke-static {v1}, Lcom/bytedance/crash/util/m;->hasLock(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/crash/java/a;->isCurrentCrash(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/bytedance/crash/upload/d;->a(Ljava/util/HashMap;Ljava/io/File;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method

.method public static scanNativeCrashlog(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/bytedance/crash/upload/d;->scanNativeCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    return-void
.end method

.method public static scanNativeCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/d$b;",
            ">;",
            "Ljava/io/FilenameFilter;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_6

    array-length v0, p1

    if-nez v0, :cond_1

    goto :goto_4

    :cond_1
    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_6

    aget-object v1, p1, v0

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v1}, Lcom/bytedance/crash/runtime/g;->isDuplicated(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "G"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/upload/d$b;

    if-nez v3, :cond_3

    new-instance v3, Lcom/bytedance/crash/upload/d$b;

    invoke-direct {v3, v2}, Lcom/bytedance/crash/upload/d$b;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v2, v3, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    new-instance v3, Lcom/bytedance/crash/upload/d$a;

    sget-object v4, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-direct {v3, v1, v4}, Lcom/bytedance/crash/upload/d$a;-><init>(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_3

    :cond_5
    :goto_2
    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    :goto_4
    return-void
.end method


# virtual methods
.method public collect(Z)V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->a()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->i()V

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->h()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/d;->g()V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/d;->a(Z)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/d;->a(Z)V

    :goto_0
    return-void
.end method

.method public doCleanFirst()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getExternalFileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;I)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;I)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/d;->a(Ljava/io/File;I)V

    return-void
.end method

.method public forceUploadWhenCrash()V
    .locals 2

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/crash/upload/d;->i:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d;->k:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public isUploadEnd()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/d;->i:Z

    return v0
.end method
