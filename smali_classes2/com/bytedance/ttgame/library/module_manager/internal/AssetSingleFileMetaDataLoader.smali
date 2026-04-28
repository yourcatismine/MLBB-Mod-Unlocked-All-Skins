.class public final Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;
.super Ljava/lang/Object;
.source "AssetSingleFileMetaDataLoader.kt"

# interfaces
.implements Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAssetSingleFileMetaDataLoader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AssetSingleFileMetaDataLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,42:1\n1642#2,2:43\n*E\n*S KotlinDebug\n*F\n+ 1 AssetSingleFileMetaDataLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader\n*L\n25#1,2:43\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;",
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;",
        "appContext",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "configFileName",
        "",
        "load",
        "",
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;",
        "module_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# instance fields
.field private final appContext:Landroid/content/Context;

.field private final configFileName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;->appContext:Landroid/content/Context;

    const-string p1, "g/metadata/metadata.json"

    iput-object p1, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;->configFileName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public load()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    const-string v1, "\u901a\u8fc7 single asset file \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u3002"

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;->configFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "appContext.assets.open(configFileName)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Closeable;

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/lang/Throwable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v1, v2

    check-cast v1, Ljava/io/InputStreamReader;

    new-instance v3, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader$load$metaDataList$1$listType$1;

    invoke-direct {v3}, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader$load$metaDataList$1$listType$1;-><init>()V

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader$load$metaDataList$1$listType$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    check-cast v1, Ljava/io/Reader;

    invoke-virtual {v4, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v0, "metaDataList"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;

    invoke-virtual {v2}, Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;->getValue()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\n"

    const-string v5, "\n"

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;->setValue(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u901a\u8fc7 single asset file \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u5931\u8d25\uff0c\u9519\u8bef\uff1aasset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetSingleFileMetaDataLoader;->configFileName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2d\u4e0d\u5b58\u5728\u4efb\u4f55 meta data \u4fe1\u606f\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logError(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u901a\u8fc7 single asset file \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u6210\u529f\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    const-string v3, "\n"

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x3e

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_1
    return-object v1

    :catchall_0
    move-exception v0

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u901a\u8fc7 single asset file \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u5931\u8d25\uff0c\u9519\u8bef\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logError(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/ModuleManager;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
