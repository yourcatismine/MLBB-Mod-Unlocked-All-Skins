.class public final Lcom/bytedance/ttgame/perfsight/status/Display;
.super Ljava/lang/Object;
.source "Display.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u000f\u001a\u00020\u0010R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/status/Display;",
        "",
        "()V",
        "displayManager",
        "Landroid/hardware/display/DisplayManager;",
        "getDisplayManager",
        "()Landroid/hardware/display/DisplayManager;",
        "setDisplayManager",
        "(Landroid/hardware/display/DisplayManager;)V",
        "refreshRate",
        "",
        "getRefreshRate",
        "()F",
        "setRefreshRate",
        "(F)V",
        "supportMultipleRefreshRate",
        "",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/bytedance/ttgame/perfsight/status/Display;

.field private static displayManager:Landroid/hardware/display/DisplayManager;

.field private static refreshRate:F


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/bytedance/ttgame/perfsight/status/Display;

    invoke-direct {v0}, Lcom/bytedance/ttgame/perfsight/status/Display;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/perfsight/status/Display;->INSTANCE:Lcom/bytedance/ttgame/perfsight/status/Display;

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v3, "display"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_4

    check-cast v1, Landroid/hardware/display/DisplayManager;

    sput-object v1, Lcom/bytedance/ttgame/perfsight/status/Display;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v1, :cond_1

    new-instance v3, Lcom/bytedance/ttgame/perfsight/status/Display$a;

    invoke-direct {v3}, Lcom/bytedance/ttgame/perfsight/status/Display$a;-><init>()V

    invoke-virtual {v1, v3, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x0

    if-lt v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->activity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v0

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/bytedance/ttgame/perfsight/status/Display;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_3

    aget-object v0, v0, v3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v0

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    sput v0, Lcom/bytedance/ttgame/perfsight/status/Display;->refreshRate:F

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "Display"

    aput-object v2, v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refresh rate "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/bytedance/ttgame/perfsight/status/Display;->refreshRate:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    return-void

    :cond_4
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.hardware.display.DisplayManager"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    sget-object v0, Lcom/bytedance/ttgame/perfsight/status/Display;->displayManager:Landroid/hardware/display/DisplayManager;

    return-object v0
.end method

.method public final getRefreshRate()F
    .locals 1

    sget v0, Lcom/bytedance/ttgame/perfsight/status/Display;->refreshRate:F

    return v0
.end method

.method public final setDisplayManager(Landroid/hardware/display/DisplayManager;)V
    .locals 0

    sput-object p1, Lcom/bytedance/ttgame/perfsight/status/Display;->displayManager:Landroid/hardware/display/DisplayManager;

    return-void
.end method

.method public final setRefreshRate(F)V
    .locals 0

    sput p1, Lcom/bytedance/ttgame/perfsight/status/Display;->refreshRate:F

    return-void
.end method

.method public final supportMultipleRefreshRate()Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_2

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->activity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_0
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :cond_2
    const/16 v2, 0x17

    if-lt v1, v2, :cond_4

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->activity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    if-eqz v1, :cond_3

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_3
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_4

    const/4 v0, 0x1

    :catchall_0
    :cond_4
    return v0
.end method
