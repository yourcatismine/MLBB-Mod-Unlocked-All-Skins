.class public final Lcom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader;
.super Ljava/lang/Object;
.source "AndroidManifestMetaDataLoader.kt"

# interfaces
.implements Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAndroidManifestMetaDataLoader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AndroidManifestMetaDataLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,34:1\n704#2:35\n777#2,2:36\n1642#2,2:38\n*E\n*S KotlinDebug\n*F\n+ 1 AndroidManifestMetaDataLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader\n*L\n22#1:35\n22#1,2:36\n23#1,2:38\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader;",
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;",
        "appContext",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader;->appContext:Landroid/content/Context;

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

    const-string v1, "\u901a\u8fc7 AndroidManifest \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u3002"

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/ttgame/library/module_manager/internal/AndroidManifestMetaDataLoader;->appContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_3

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    const-string v6, "it"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v8, "__gsdk_manifest"

    const/4 v9, 0x0

    invoke-static {v5, v8, v9, v6, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    check-cast v3, Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    const-string v5, "applicationMetaData.getString(metaKey)!!"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;

    const-string v6, "metaKey"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v3, v4}, Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    const-string v2, "\u901a\u8fc7 AndroidManifest \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u5931\u8d25\uff0c\u9519\u8bef\uff1aAndroidManifest \u4e2d\u4e0d\u5b58\u5728\u4efb\u4f55 meta data \u4fe1\u606f\u3002"

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logError(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u901a\u8fc7 AndroidManifest \u88c5\u8f7d\u7ec4\u4ef6\u4fe1\u606f\u6210\u529f\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, v0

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

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    :goto_2
    return-object v0
.end method
