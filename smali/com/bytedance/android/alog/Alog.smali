.class public Lcom/bytedance/android/alog/Alog;
.super Ljava/lang/Object;
.source "Alog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/android/alog/Alog$b;,
        Lcom/bytedance/android/alog/Alog$a;,
        Lcom/bytedance/android/alog/Alog$f;,
        Lcom/bytedance/android/alog/Alog$c;,
        Lcom/bytedance/android/alog/Alog$e;,
        Lcom/bytedance/android/alog/Alog$g;,
        Lcom/bytedance/android/alog/Alog$d;
    }
.end annotation


# static fields
.field public static final LEVEL_ALL:I = 0x0

.field public static final LEVEL_DEBUG:I = 0x1

.field public static final LEVEL_ERROR:I = 0x4

.field public static final LEVEL_FATAL:I = 0x5

.field public static final LEVEL_INFO:I = 0x2

.field public static final LEVEL_SILENT:I = 0x6

.field public static final LEVEL_VERBOSE:I = 0x0

.field public static final LEVEL_WARNING:I = 0x3

.field static final a:J = 0x0L

.field private static final b:Ljava/lang/String; = "alog"

.field private static final c:Ljava/lang/String; = "/alog"

.field private static final d:Ljava/lang/String; = "default"

.field private static final e:I = 0x0

.field private static final f:Z = false

.field private static final g:I = 0x200000

.field private static final h:I = 0x1400000

.field private static final i:I = 0x7

.field private static final j:I = 0x10000

.field private static final k:I = 0x30000

.field private static final l:I

.field private static final m:I

.field private static final n:I

.field private static final o:I

.field private static final p:I

.field private static final q:I

.field private static final r:Ljava/lang/String; = "b012e20c9aab1cb5257aca2069cb79a9339b3a2224f771c78d64972137936eaf0b2f7ebd8d46c2607e1d7fe7723d40b147b8ecfa8fe2eaeee05210c75822381a"

.field private static final s:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static t:Z


# instance fields
.field private A:Ljava/lang/String;

.field private B:Ljava/lang/String;

.field private C:J

.field private u:Landroid/content/Context;

.field private v:I

.field private w:Ljava/lang/String;

.field private x:Ljava/lang/String;

.field private y:I

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/bytedance/android/alog/Alog$d;->SAFE:Lcom/bytedance/android/alog/Alog$d;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$d;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->l:I

    sget-object v0, Lcom/bytedance/android/alog/Alog$g;->RAW:Lcom/bytedance/android/alog/Alog$g;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$g;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->m:I

    sget-object v0, Lcom/bytedance/android/alog/Alog$e;->DEFAULT:Lcom/bytedance/android/alog/Alog$e;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$e;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->n:I

    sget-object v0, Lcom/bytedance/android/alog/Alog$c;->ZSTD:Lcom/bytedance/android/alog/Alog$c;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$c;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->o:I

    sget-object v0, Lcom/bytedance/android/alog/Alog$f;->TEA_16:Lcom/bytedance/android/alog/Alog$f;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$f;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->p:I

    sget-object v0, Lcom/bytedance/android/alog/Alog$a;->EC_SECP256K1:Lcom/bytedance/android/alog/Alog$a;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog$a;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/alog/Alog;->q:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/android/alog/Alog;->s:Ljava/util/ArrayList;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/android/alog/Alog;->t:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)V
    .locals 6

    move-object v0, p0

    move/from16 v1, p10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v2, p1

    iput-object v2, v0, Lcom/bytedance/android/alog/Alog;->u:Landroid/content/Context;

    move v2, p2

    iput v2, v0, Lcom/bytedance/android/alog/Alog;->v:I

    move-object v3, p5

    iput-object v3, v0, Lcom/bytedance/android/alog/Alog;->w:Ljava/lang/String;

    move-object v4, p9

    iput-object v4, v0, Lcom/bytedance/android/alog/Alog;->x:Ljava/lang/String;

    iput v1, v0, Lcom/bytedance/android/alog/Alog;->y:I

    div-int v5, p11, v1

    iput v5, v0, Lcom/bytedance/android/alog/Alog;->z:I

    const/4 v5, 0x0

    iput-object v5, v0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    move-object v5, p4

    iput-object v5, v0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    invoke-static/range {p2 .. p19}, Lcom/bytedance/android/alog/Alog;->nativeCreate(IZLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/android/alog/Alog;->C:J

    const-string/jumbo v1, "zhqin"

    const-string v2, "in new Alog"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic a()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->l:I

    return v0
.end method

.method static synthetic b()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->m:I

    return v0
.end method

.method static synthetic c()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->n:I

    return v0
.end method

.method static synthetic d()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->o:I

    return v0
.end method

.method static synthetic e()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->p:I

    return v0
.end method

.method static synthetic f()I
    .locals 1

    sget v0, Lcom/bytedance/android/alog/Alog;->q:I

    return v0
.end method

.method static synthetic g()Ljava/util/ArrayList;
    .locals 1

    sget-object v0, Lcom/bytedance/android/alog/Alog;->s:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static getLogs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/bytedance/android/alog/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized init()V
    .locals 2

    const-class v0, Lcom/bytedance/android/alog/Alog;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v1}, Lcom/bytedance/android/alog/Alog;->init(Lcom/bytedance/android/alog/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized init(Lcom/bytedance/android/alog/b;)V
    .locals 2

    const-class v0, Lcom/bytedance/android/alog/Alog;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/android/alog/Alog;->t:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-nez p0, :cond_1

    :try_start_1
    const-string p0, "alog"

    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v1, "alog"

    invoke-interface {p0, v1}, Lcom/bytedance/android/alog/b;->loadLibrary(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/android/alog/Alog;->t:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static native nativeAsyncFlush(J)V
.end method

.method private static native nativeCreate(IZLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)J
.end method

.method private static native nativeDestroy(J)V
.end method

.method private static native nativeGetLegacyFlushFuncAddr()J
.end method

.method private static native nativeGetLegacyGetLogFileDirFuncAddr()J
.end method

.method private static native nativeGetLegacyWriteFuncAddr()J
.end method

.method private static native nativeGetNativeWriteFuncAddr()J
.end method

.method static native nativeSetDefaultInstance(J)V
.end method

.method private static native nativeSetLevel(JI)V
.end method

.method private static native nativeSetSyslog(JZ)V
.end method

.method private static native nativeSyncFlush(J)V
.end method

.method private static native nativeTimedSyncFlush(JI)V
.end method

.method private static native nativeWrite(JILjava/lang/String;Ljava/lang/String;)V
.end method

.method private static native nativeWriteAsyncMsg(JILjava/lang/String;Ljava/lang/String;JJ)V
.end method


# virtual methods
.method public asyncFlush()V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lcom/bytedance/android/alog/Alog;->nativeAsyncFlush(J)V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    iput-object v4, p0, Lcom/bytedance/android/alog/Alog;->u:Landroid/content/Context;

    const/4 v4, 0x6

    iput v4, p0, Lcom/bytedance/android/alog/Alog;->v:I

    invoke-static {v0, v1}, Lcom/bytedance/android/alog/Alog;->nativeDestroy(J)V

    iput-wide v2, p0, Lcom/bytedance/android/alog/Alog;->C:J

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public f(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public finalize()V
    .locals 1

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->finalize()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lcom/bytedance/android/alog/Alog;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lcom/bytedance/android/alog/Alog;->close()V

    throw v0
.end method

.method public getLastFetchErrorInfo()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/android/alog/a;->a()Ljava/util/HashMap;

    move-result-object v0

    return-object v0
.end method

.method public getLegacyFlushFuncAddr()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->nativeGetLegacyFlushFuncAddr()J

    move-result-wide v2

    :cond_0
    return-wide v2
.end method

.method public getLegacyGetLogFileDirFuncAddr()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->nativeGetLegacyGetLogFileDirFuncAddr()J

    move-result-wide v2

    :cond_0
    return-wide v2
.end method

.method public getLegacyWriteFuncAddr()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->nativeGetLegacyWriteFuncAddr()J

    move-result-wide v2

    :cond_0
    return-wide v2
.end method

.method public getLogs(JJ)[Ljava/io/File;
    .locals 7

    iget-object v0, p0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/android/alog/Alog;->u:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/android/alog/d;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/io/File;

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/android/alog/Alog;->w:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    move-wide v3, p1

    move-wide v5, p3

    invoke-static/range {v0 .. v6}, Lcom/bytedance/android/alog/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getLogs(Ljava/lang/String;JJ)[Ljava/io/File;
    .locals 7

    iget-object v2, p0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/android/alog/Alog;->getLogs(Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getLogs(Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;
    .locals 7

    iget-object v0, p0, Lcom/bytedance/android/alog/Alog;->w:Ljava/lang/String;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-static/range {v0 .. v6}, Lcom/bytedance/android/alog/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getNativeRef()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    return-wide v0
.end method

.method public getNativeWriteFuncAddr()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->nativeGetNativeWriteFuncAddr()J

    move-result-wide v2

    :cond_0
    return-wide v2
.end method

.method public getStatus()Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    sget-boolean v1, Lcom/bytedance/android/alog/Alog;->t:Z

    if-nez v1, :cond_0

    const-string v1, "not inited"

    return-object v1

    :cond_0
    iget-object v1, v0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/bytedance/android/alog/Alog;->u:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/android/alog/d;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    :cond_1
    iget-object v1, v0, Lcom/bytedance/android/alog/Alog;->A:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, "get process name failed"

    return-object v1

    :cond_2
    const/16 v2, 0x3a

    const/16 v3, 0x2d

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/bytedance/android/alog/Alog;->x:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v1, "cache dir not exists"

    return-object v1

    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_4

    const-string v1, "cache dir is empty"

    return-object v1

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "__"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".alog.cache.guard"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "^"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    invoke-static {v7}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "__\\d{5}\\.alog\\.cache$"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    array-length v7, v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v8, v7, :cond_9

    aget-object v13, v3, v8

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, 0x6000

    cmp-long v17, v13, v15

    if-ltz v17, :cond_5

    add-int/lit8 v10, v10, 0x1

    :cond_5
    move-object/from16 v16, v3

    :cond_6
    move-object v15, v6

    move/from16 v17, v7

    goto :goto_1

    :cond_7
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v16, v3

    iget-object v3, v0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v13

    iget v3, v0, Lcom/bytedance/android/alog/Alog;->y:I

    move-object v15, v6

    move/from16 v17, v7

    int-to-long v6, v3

    cmp-long v3, v13, v6

    if-ltz v3, :cond_8

    add-int/lit8 v12, v12, 0x1

    :cond_8
    :goto_1
    add-int/lit8 v8, v8, 0x1

    move-object v6, v15

    move-object/from16 v3, v16

    move/from16 v7, v17

    goto :goto_0

    :cond_9
    const/4 v3, 0x1

    if-ge v9, v3, :cond_a

    const-string v1, "alog_trace"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "cache guard not exists"

    return-object v1

    :cond_a
    if-ge v10, v3, :cond_b

    const-string v1, "cache guard size insufficiently"

    return-object v1

    :cond_b
    iget v2, v0, Lcom/bytedance/android/alog/Alog;->z:I

    if-ge v11, v2, :cond_c

    const-string v1, "cache block count insufficiently"

    return-object v1

    :cond_c
    if-ge v12, v2, :cond_d

    const-string v1, "cache block size insufficiently"

    return-object v1

    :cond_d
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/bytedance/android/alog/Alog;->w:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_e

    const-string v1, "log dir not exists"

    return-object v1

    :cond_e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "^\\d{4}_\\d{2}_\\d{2}_\\d+__"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/bytedance/android/alog/Alog;->B:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\\.alog\\.hot$"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    new-instance v3, Lcom/bytedance/android/alog/Alog$1;

    invoke-direct {v3, v0, v1}, Lcom/bytedance/android/alog/Alog$1;-><init>(Lcom/bytedance/android/alog/Alog;Ljava/util/regex/Pattern;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_10

    array-length v1, v1

    if-nez v1, :cond_f

    goto :goto_2

    :cond_f
    const-string v1, "OK"

    return-object v1

    :cond_10
    :goto_2
    const-string v1, "no log file for current process and instance"

    return-object v1
.end method

.method public i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setLevel(I)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/android/alog/Alog;->nativeSetLevel(JI)V

    :cond_0
    return-void
.end method

.method public setSyslog(Z)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/android/alog/Alog;->nativeSetSyslog(JZ)V

    :cond_0
    return-void
.end method

.method public syncFlush()V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lcom/bytedance/android/alog/Alog;->nativeSyncFlush(J)V

    :cond_0
    return-void
.end method

.method public timedSyncFlush(I)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lcom/bytedance/android/alog/Alog;->nativeTimedSyncFlush(JI)V

    :cond_0
    return-void
.end method

.method public v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public write(ILjava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget v2, p0, Lcom/bytedance/android/alog/Alog;->v:I

    if-lt p1, v2, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/android/alog/Alog;->nativeWrite(JILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public writeAsyncMsg(ILjava/lang/String;Ljava/lang/String;JJ)V
    .locals 10

    move-object v0, p0

    iget-wide v1, v0, Lcom/bytedance/android/alog/Alog;->C:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    iget v3, v0, Lcom/bytedance/android/alog/Alog;->v:I

    move v4, p1

    if-lt v4, v3, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    move-wide/from16 v8, p6

    invoke-static/range {v1 .. v9}, Lcom/bytedance/android/alog/Alog;->nativeWriteAsyncMsg(JILjava/lang/String;Ljava/lang/String;JJ)V

    :cond_0
    return-void
.end method
