.class Lcom/bytedance/bae/base/NativeLibrary;
.super Ljava/lang/Object;
.source "NativeLibrary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/base/NativeLibrary$DefaultLoader;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "NativeLibrary"

.field private static libraryLoaded:Z

.field private static loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

.field private static lock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/bae/base/NativeLibrary;->lock:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/NativeLibrary;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/NativeLibrary;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method static disposeListener()V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/NativeLibrary;->loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/bae/base/NativeLibrary;->loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

    :cond_0
    return-void
.end method

.method static initialize(Lcom/bytedance/bae/base/NativeLibraryLoader;Ljava/lang/String;)V
    .locals 4

    const-string v0, "Loading native library: "

    sget-object v1, Lcom/bytedance/bae/base/NativeLibrary;->lock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/bytedance/bae/base/NativeLibrary;->libraryLoaded:Z

    if-eqz v2, :cond_1

    sget-object p0, Lcom/bytedance/bae/base/NativeLibrary;->TAG:Ljava/lang/String;

    const-string v0, "Native library has already been loaded."

    invoke-static {p0, v0}, Lcom/bytedance/bae/base/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/bytedance/bae/base/NativeLibrary;->loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/bytedance/bae/base/NativeLibraryLoadListener;->onLoadAlready(Ljava/lang/String;)V

    :cond_0
    monitor-exit v1

    return-void

    :cond_1
    sget-object v2, Lcom/bytedance/bae/base/NativeLibrary;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lcom/bytedance/bae/base/NativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/bytedance/bae/base/NativeLibrary;->libraryLoaded:Z

    sget-object v0, Lcom/bytedance/bae/base/NativeLibrary;->loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

    if-eqz v0, :cond_3

    if-eqz p0, :cond_2

    invoke-interface {v0, p1}, Lcom/bytedance/bae/base/NativeLibraryLoadListener;->onLoadSuccess(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-interface {v0, p1}, Lcom/bytedance/bae/base/NativeLibraryLoadListener;->onLoadError(Ljava/lang/String;)V

    :cond_3
    :goto_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static isLoaded()Z
    .locals 2

    sget-object v0, Lcom/bytedance/bae/base/NativeLibrary;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/bae/base/NativeLibrary;->libraryLoaded:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static setLoadListener(Lcom/bytedance/bae/base/NativeLibraryLoadListener;)V
    .locals 0

    sput-object p0, Lcom/bytedance/bae/base/NativeLibrary;->loadListener:Lcom/bytedance/bae/base/NativeLibraryLoadListener;

    return-void
.end method
