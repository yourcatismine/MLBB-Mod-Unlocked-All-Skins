.class public Lcom/benchmark/tools/BXByteBenchLibsLoader;
.super Lcom/benchmark/tools/BXNativeLibsLoader;
.source "BXByteBenchLibsLoader.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBenchLIbsLoader"

.field private static volatile isLibsLoaded:Z

.field protected static sLibraryReferenceList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/benchmark/tools/BXByteBenchLibsLoader;->sLibraryReferenceList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/tools/BXNativeLibsLoader;-><init>()V

    return-void
.end method

.method public static isLibsLoaded()Z
    .locals 1

    sget-boolean v0, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded:Z

    return v0
.end method

.method public static loadLibs()V
    .locals 3

    sget-boolean v0, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "bytebench"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/benchmark/tools/BXByteBenchLibsLoader;->mLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    sget-object v1, Lcom/benchmark/tools/BXByteBenchLibsLoader;->mLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

    invoke-interface {v1, v0}, Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;->onLoadNativeLibs(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2

    sput-boolean v2, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded:Z

    return-void

    :cond_1
    sget-object v1, Lcom/benchmark/tools/BXByteBenchLibsLoader;->sDefaultLibraryLoader:Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;

    invoke-interface {v1, v0}, Lcom/benchmark/tools/BXNativeLibsLoader$ILibraryLoader;->onLoadNativeLibs(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2

    sput-boolean v2, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded:Z

    return-void

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded:Z

    return-void
.end method
