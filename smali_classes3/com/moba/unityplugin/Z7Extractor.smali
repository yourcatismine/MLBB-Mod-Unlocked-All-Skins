.class public Lcom/moba/unityplugin/Z7Extractor;
.super Ljava/lang/Object;
.source "Z7Extractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;
    }
.end annotation


# static fields
.field public static final DEFAULT_IN_BUF_SIZE:J = 0x1000000L

.field public static final EXTRACT_MSG_ERROR:I = 0x3

.field public static final EXTRACT_MSG_GET_FILENUM:I = 0x1

.field public static final EXTRACT_MSG_PROGRESS:I = 0x2

.field public static final EXTRACT_MSG_START:I = 0x0

.field public static final EXTRACT_MSG_SUCCEED:I = 0x4

.field private static final TAG:Ljava/lang/String; = "MobaGame-Z7"

.field private static mVersion:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native ExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I
.end method

.method private static native ExtractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I
.end method

.method private static native GetLzmaVersion()Ljava/lang/String;
.end method

.method public static extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;)I
    .locals 6

    const-wide/32 v4, 0x1000000

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/moba/unityplugin/Z7Extractor;->extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I

    move-result p0

    return p0
.end method

.method public static extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I
    .locals 6

    const-string v0, "MobaGame-Z7, extractAsset, prepareOutputDir, mkdirs failed: "

    const-string v1, "MobaGame-Z7, extractAsset, prepareOutputDir, is not directory: "

    const-string v2, "MobaGame-Z7, extractAsset, prepareOutputDir, dir: "

    const-string v3, "MobaGame-Z7"

    if-nez p0, :cond_1

    const p0, 0x1863e    # 1.39993E-40f

    if-eqz p3, :cond_0

    :try_start_0
    const-string p1, "extractAsset, assetManager is null"

    invoke-interface {p3, p0, p1}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V

    :cond_0
    return p0

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    const p0, 0x1863f    # 1.39994E-40f

    if-eqz p3, :cond_2

    const-string p1, "extractAsset, fileName is null or empty"

    invoke-interface {p3, p0, p1}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V

    :cond_2
    return p0

    :cond_3
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    const p0, 0x18640    # 1.39995E-40f

    if-eqz p3, :cond_4

    const-string p1, "extractAsset, outputDir is null or empty"

    invoke-interface {p3, p0, p1}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_4
    return p0

    :cond_5
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    :cond_7
    :goto_0
    invoke-static/range {p0 .. p5}, Lcom/moba/unityplugin/Z7Extractor;->ExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return p0

    :catchall_1
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "MobaGame-Z7, extractAsset, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    const p0, 0x1863d    # 1.39991E-40f

    return p0
.end method

.method public static extractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;)I
    .locals 2

    const-wide/32 v0, 0x1000000

    invoke-static {p0, p1, p2, v0, v1}, Lcom/moba/unityplugin/Z7Extractor;->extractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I

    move-result p0

    return p0
.end method

.method public static extractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I
    .locals 6

    const-string v0, "MobaGame-Z7"

    const-string v1, "MobaGame-Z7, extractFile, prepareOutputDir, mkdirs failed: "

    const-string v2, "MobaGame-Z7, extractFile, prepareOutputDir, is not directory: "

    const-string v3, "MobaGame-Z7, extractFile, prepareOutputDir, dir: "

    const-string v4, "extractFile, filePath not exists: "

    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const p0, 0x1866f

    if-eqz p2, :cond_0

    const-string p1, "extractFile, filePath is null or empty"

    invoke-interface {p2, p0, p1}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V

    :cond_0
    return p0

    :cond_1
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3

    const p1, 0x18670

    if-eqz p2, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V

    :cond_2
    return p1

    :cond_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    const p0, 0x18671

    if-eqz p2, :cond_4

    const-string p1, "extractFile, outputDir is null or empty"

    invoke-interface {p2, p0, p1}, Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;->onError(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_4
    return p0

    :cond_5
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Throwable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    :cond_7
    :goto_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/Z7Extractor;->ExtractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return p0

    :catchall_1
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "MobaGame-Z7, extractFile, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    const p0, 0x1866e

    return p0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/Z7Extractor;->mVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Z7Extractor;->GetLzmaVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/Z7Extractor;->mVersion:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getVersion, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGame-Z7"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/Z7Extractor;->mVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static startExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 6

    const-wide/32 v4, 0x1000000

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/moba/unityplugin/Z7Extractor;->startExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;J)V

    return-void
.end method

.method public static startExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;J)V
    .locals 8

    :try_start_0
    new-instance v7, Lcom/moba/unityplugin/Z7Extractor$1;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/moba/unityplugin/Z7Extractor$1;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;J)V

    const-string p0, "MobaGame-Z7-StartExtractAsset"

    invoke-virtual {v7, p0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "StartExtractAsset, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MobaGame-Z7"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
