.class public interface abstract Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;
.super Ljava/lang/Object;
.source "MetaDataLoader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008`\u0018\u0000 \u00052\u00020\u0001:\u0001\u0005J\u000e\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H&\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;",
        "",
        "load",
        "",
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;",
        "Companion",
        "module_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# static fields
.field public static final Companion:Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

.field public static final commonPrefix:Ljava/lang/String; = "__gsdk_manifest"

.field public static final componentCommonPrefix:Ljava/lang/String; = "__gsdk_manifest_component__"

.field public static final libraryCommonPrefix:Ljava/lang/String; = "__gsdk_manifest_library__"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;->$$INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;->Companion:Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

    return-void
.end method


# virtual methods
.method public abstract load()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/library/module_manager/internal/MetaData;",
            ">;"
        }
    .end annotation
.end method
