.class public final Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;
.super Ljava/lang/Object;
.source "SubModuleContext.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u0007\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0008\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\t\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0010\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;",
        "",
        "appContext",
        "Landroid/content/Context;",
        "sdkConfig",
        "Lcom/bytedance/ttgame/core/SdkConfig;",
        "(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "boot_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# instance fields
.field public final appContext:Landroid/content/Context;

.field public final sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V
    .locals 1

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sdkConfig"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    return-void
.end method

.method public static synthetic copy$default(Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;ILjava/lang/Object;)Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->copy(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method public final component2()Lcom/bytedance/ttgame/core/SdkConfig;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    return-object v0
.end method

.method public final copy(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;
    .locals 1

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sdkConfig"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    invoke-direct {v0, p1, p2}, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;-><init>(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    iget-object p1, p1, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SubModuleContext(appContext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->appContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sdkConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
