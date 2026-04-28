.class public final Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;
.super Ljava/lang/Object;
.source "VKCaptchaActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vk/api/sdk/ui/VKCaptchaActivity;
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
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;",
        "",
        "()V",
        "KEY_URL",
        "",
        "lastKey",
        "getLastKey",
        "()Ljava/lang/String;",
        "setLastKey",
        "(Ljava/lang/String;)V",
        "start",
        "",
        "context",
        "Landroid/content/Context;",
        "img",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLastKey()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->access$getLastKey$cp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final setLastKey(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->access$setLastKey$cp(Ljava/lang/String;)V

    return-void
.end method

.method public final start(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "img"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion$start$1;

    invoke-direct {v0, p1, p2}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion$start$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Runnable;

    const/4 p1, 0x2

    const/4 p2, 0x0

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2, p1, p2}, Lcom/vk/api/sdk/VKScheduler;->runOnMainThread$default(Ljava/lang/Runnable;JILjava/lang/Object;)V

    return-void
.end method
