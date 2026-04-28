.class public final Lcom/bytedance/ttgame/library/module_manager/internal/Logger;
.super Ljava/lang/Object;
.source "Logger.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0008\u00c0\u0002\u0018\u00002\u00020\u0001:\u0001\u0012B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004J\u000e\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004J\u000e\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004J\u000e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004J\u000e\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\n\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/Logger;",
        "",
        "()V",
        "TAG",
        "",
        "level",
        "Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;",
        "getLevel",
        "()Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;",
        "setLevel",
        "(Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;)V",
        "logError",
        "",
        "msg",
        "logInfo",
        "logSuccess",
        "logVerbose",
        "logWarning",
        "LEVEL",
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
.field public static final INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

.field private static final TAG:Ljava/lang/String; = "ModuleManager"

.field private static level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    invoke-direct {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLevel()Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;
    .locals 1

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    return-object v0
.end method

.method public final logError(Ljava/lang/String;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v1

    if-gt v0, v1, :cond_0

    const-string v0, "ModuleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final logInfo(Ljava/lang/String;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->INFO:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v1

    if-gt v0, v1, :cond_0

    const-string v0, "ModuleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final logSuccess(Ljava/lang/String;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v1

    if-gt v0, v1, :cond_0

    const-string v0, "ModuleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final logVerbose(Ljava/lang/String;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->VERBOSE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v1

    if-gt v0, v1, :cond_0

    const-string v0, "ModuleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final logWarning(Ljava/lang/String;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v0

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->getValue()I

    move-result v1

    if-gt v0, v1, :cond_0

    const-string v0, "ModuleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final setLevel(Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->level:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    return-void
.end method
