.class public Lcom/bytedance/crash/nativecrash/g;
.super Ljava/lang/Object;
.source "NativeFileParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/nativecrash/g$g;,
        Lcom/bytedance/crash/nativecrash/g$f;,
        Lcom/bytedance/crash/nativecrash/g$a;,
        Lcom/bytedance/crash/nativecrash/g$h;,
        Lcom/bytedance/crash/nativecrash/g$d;,
        Lcom/bytedance/crash/nativecrash/g$b;,
        Lcom/bytedance/crash/nativecrash/g$e;,
        Lcom/bytedance/crash/nativecrash/g$c;
    }
.end annotation


# static fields
.field private static final a:I = 0x3c0

.field private static final b:I = 0x15e


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkThreadFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/util/NativeTools;->getThreadInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/util/NativeTools;->updateEspInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static getLeakThreads(Ljava/io/File;Ljava/io/File;)Lorg/json/JSONArray;
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$f;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/nativecrash/g$f;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/g$f;->b()Ljava/util/HashMap;

    move-result-object p0

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$g;

    invoke-direct {v0, p1}, Lcom/bytedance/crash/nativecrash/g$g;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/nativecrash/g$g;->a(Ljava/util/HashMap;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static getRSSInfo(Ljava/lang/String;)I
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$d;

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashMemInfoFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/bytedance/crash/nativecrash/g$d;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/g$d;->a()I

    move-result p0

    return p0
.end method

.method public static getTotalFdCount(Ljava/lang/String;)I
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$a;

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashFdsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/bytedance/crash/nativecrash/g$a;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/g$a;->a()I

    move-result p0

    return p0
.end method

.method public static getTotalMemSize(Ljava/lang/String;)I
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$b;

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashMemInfoFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/bytedance/crash/nativecrash/g$b;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/g$b;->a()I

    move-result p0

    return p0
.end method

.method public static getTotalThreadsCount(Ljava/lang/String;)I
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$h;

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/bytedance/crash/nativecrash/g$h;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/g$h;->a()I

    move-result p0

    return p0
.end method

.method public static parseAll(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/nativecrash/g$c;
    .locals 6

    new-instance v0, Lcom/bytedance/crash/nativecrash/g$c;

    invoke-direct {v0}, Lcom/bytedance/crash/nativecrash/g$c;-><init>()V

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/g;->checkThreadFile(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p0, v0, Lcom/bytedance/crash/nativecrash/g$c;->mNativeUUID:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalMemSize(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mVmsize:I

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalFdCount(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mFdCount:I

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalThreadsCount(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mThreadsCount:I

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getRSSInfo(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mRSS:I

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashFdsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/k;->changeContentOfFDsFile(Ljava/io/File;Ljava/io/File;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashFdsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/g$c;->a(Lcom/bytedance/crash/nativecrash/g$c;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/nativecrash/d;->a(Ljava/io/File;Ljava/util/Map;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsLeakFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsRoutineFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/nativecrash/g;->getLeakThreads(Ljava/io/File;Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    iput v2, v0, Lcom/bytedance/crash/nativecrash/g$c;->mLeakThreadCount:I

    iget v2, v0, Lcom/bytedance/crash/nativecrash/g$c;->mLeakThreadCount:I

    if-lez v2, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsLeakResultFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONArray;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    iget v1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mVmsize:I

    int-to-long v1, v1

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->getNativeOOMThreshold()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_3

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v1

    invoke-virtual {v1, p1, p0}, Lcom/bytedance/crash/util/NativeTools;->getOOMReason(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/bytedance/crash/util/w;->getMapsSize(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/q;->propertiesToJsonArray(Ljava/util/Properties;)Lorg/json/JSONArray;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/crash/nativecrash/g$c;->mmapsSize:Lorg/json/JSONArray;

    const-string p0, "GPU"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "THREAD_STACK"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const-string p0, "EMPTY"

    iput-object p0, v0, Lcom/bytedance/crash/nativecrash/g$c;->mOOMReason:Ljava/lang/String;

    goto :goto_2

    :cond_2
    :goto_1
    iput-object p1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mOOMReason:Ljava/lang/String;

    :goto_2
    return-object v0

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v1

    invoke-virtual {v1, p1, p0}, Lcom/bytedance/crash/util/NativeTools;->getOOMReason(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mOOMReason:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/util/w;->getMapsSize(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/q;->propertiesToJsonArray(Ljava/util/Properties;)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/crash/nativecrash/g$c;->mmapsSize:Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/bytedance/apm/maps/a;->addMapInfo(Ljava/util/Map;)V

    return-object v0
.end method
