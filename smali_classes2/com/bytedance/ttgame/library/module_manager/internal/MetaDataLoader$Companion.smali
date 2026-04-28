.class public final Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;
.super Ljava/lang/Object;
.source "MetaDataLoader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;",
        "",
        "()V",
        "commonPrefix",
        "",
        "componentCommonPrefix",
        "libraryCommonPrefix",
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
.field static final synthetic $$INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

.field public static final commonPrefix:Ljava/lang/String; = "__gsdk_manifest"

.field public static final componentCommonPrefix:Ljava/lang/String; = "__gsdk_manifest_component__"

.field public static final libraryCommonPrefix:Ljava/lang/String; = "__gsdk_manifest_library__"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

    invoke-direct {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;->$$INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/MetaDataLoader$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
