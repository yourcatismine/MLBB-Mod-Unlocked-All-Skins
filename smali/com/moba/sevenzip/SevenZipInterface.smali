.class public Lcom/moba/sevenzip/SevenZipInterface;
.super Ljava/lang/Object;
.source "SevenZipInterface.java"


# static fields
.field public static final DEFAULT_IN_BUF_SIZE:J = 0x1000000L

.field private static final TAG:Ljava/lang/String; = "SevenZipInterface"

.field private static mVersion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    :try_start_0
    const-string v0, "7zip"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "static, 7zip loadLibrary, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SevenZipInterface"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string v0, ""

    sput-object v0, Lcom/moba/sevenzip/SevenZipInterface;->mVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 5

    const-string v0, "getVersion, Throwable: "

    sget-object v1, Lcom/moba/sevenzip/SevenZipInterface;->mVersion:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_0
    const-class v1, Lcom/moba/sevenzip/SevenZipInterface;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/moba/sevenzip/SevenZipInterface;->mVersion:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_2

    :cond_1
    :try_start_1
    invoke-static {}, Lcom/moba/sevenzip/SevenZipInterface;->nativeGetLzmaVersion()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/moba/sevenzip/SevenZipInterface;->mVersion:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    const-string v3, "SevenZipInterface"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_3
    sget-object v0, Lcom/moba/sevenzip/SevenZipInterface;->mVersion:Ljava/lang/String;

    return-object v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public static native nativeExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipNativeCallback;J)I
.end method

.method public static native nativeExtractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipNativeCallback;J)I
.end method

.method private static native nativeGetLzmaVersion()Ljava/lang/String;
.end method
