.class public Lcom/benchmark/tools/BXNativeLibsLoader;
.super Ljava/lang/Object;
.source "BXNativeLibsLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;,
        Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;,
        Lcom/benchmark/tools/BXNativeLibsLoader$DefaultLibraryLoader;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BXNativeLibsLoader"

.field protected static mLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

.field private static sContext:Landroid/content/Context;

.field protected static sDefaultLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/benchmark/tools/BXNativeLibsLoader$DefaultLibraryLoader;

    invoke-direct {v0}, Lcom/benchmark/tools/BXNativeLibsLoader$DefaultLibraryLoader;-><init>()V

    sput-object v0, Lcom/benchmark/tools/BXNativeLibsLoader;->sDefaultLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/benchmark/tools/BXNativeLibsLoader;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method public static declared-synchronized setContext(Landroid/content/Context;)V
    .locals 1

    const-class v0, Lcom/benchmark/tools/BXNativeLibsLoader;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/benchmark/tools/BXNativeLibsLoader;->sContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setLibraryLoad(Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;)V
    .locals 0

    sput-object p0, Lcom/benchmark/tools/BXNativeLibsLoader;->mLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

    return-void
.end method
