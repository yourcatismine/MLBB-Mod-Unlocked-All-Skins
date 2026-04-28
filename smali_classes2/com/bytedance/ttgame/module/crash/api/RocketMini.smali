.class public final Lcom/bytedance/ttgame/module/crash/api/RocketMini;
.super Ljava/lang/Object;
.source "RocketMini.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J%\u0010\u0003\u001a\u0004\u0018\u0001H\u0004\"\u0008\u0008\u0000\u0010\u0004*\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u0002H\u00040\u0007\u00a2\u0006\u0002\u0010\u0008J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/bytedance/ttgame/module/crash/api/RocketMini;",
        "",
        "()V",
        "getComponent",
        "T",
        "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
        "clazz",
        "Ljava/lang/Class;",
        "(Ljava/lang/Class;)Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
        "initAfterAttachBaseContext",
        "",
        "application",
        "Landroid/content/Context;",
        "crash_api_isolate_i18nRelease"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/bytedance/ttgame/module/crash/api/RocketMini;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/module/crash/api/RocketMini;

    invoke-direct {v0}, Lcom/bytedance/ttgame/module/crash/api/RocketMini;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/module/crash/api/RocketMini;->INSTANCE:Lcom/bytedance/ttgame/module/crash/api/RocketMini;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getComponent(Ljava/lang/Class;)Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "clazz"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/ModuleManager;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p1, v1, v2, v1}, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->getPublicService$default(Lcom/bytedance/ttgame/library/module_manager/ModuleManager;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/Object;)Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;

    move-result-object p1

    return-object p1
.end method

.method public final initAfterAttachBaseContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/ModuleManager;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->setAppContext(Landroid/content/Context;)V

    return-void
.end method
