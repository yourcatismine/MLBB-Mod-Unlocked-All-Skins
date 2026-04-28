.class public interface abstract Lcom/vk/api/sdk/auth/VKAuthCallback;
.super Ljava/lang/Object;
.source "VKAuthCallback.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/auth/VKAuthCallback$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008f\u0018\u0000 \t2\u00020\u0001:\u0001\tJ\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H&\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/vk/api/sdk/auth/VKAuthCallback;",
        "",
        "onLogin",
        "",
        "token",
        "Lcom/vk/api/sdk/auth/VKAccessToken;",
        "onLoginFailed",
        "errorCode",
        "",
        "Companion",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final AUTH_CANCELED:I = 0x1

.field public static final Companion:Lcom/vk/api/sdk/auth/VKAuthCallback$Companion;

.field public static final UNKNOWN_ERROR:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/vk/api/sdk/auth/VKAuthCallback$Companion;->$$INSTANCE:Lcom/vk/api/sdk/auth/VKAuthCallback$Companion;

    sput-object v0, Lcom/vk/api/sdk/auth/VKAuthCallback;->Companion:Lcom/vk/api/sdk/auth/VKAuthCallback$Companion;

    return-void
.end method


# virtual methods
.method public abstract onLogin(Lcom/vk/api/sdk/auth/VKAccessToken;)V
.end method

.method public abstract onLoginFailed(I)V
.end method
