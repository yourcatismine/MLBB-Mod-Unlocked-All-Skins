.class public final Lcom/vk/api/sdk/auth/VKAuthManager;
.super Ljava/lang/Object;
.source "VKAuthManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/auth/VKAuthManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVKAuthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VKAuthManager.kt\ncom/vk/api/sdk/auth/VKAuthManager\n*L\n1#1,131:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u001e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0000\u0018\u0000  2\u00020\u0001:\u0001 B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u0005\u001a\u00020\u0006J\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008J\u0006\u0010\t\u001a\u00020\nJ\u001c\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fJ(\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u0018J\u0012\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u0016H\u0002J\u0018\u0010\u001c\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0018\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/vk/api/sdk/auth/VKAuthManager;",
        "",
        "keyValueStorage",
        "Lcom/vk/api/sdk/VKKeyValueStorage;",
        "(Lcom/vk/api/sdk/VKKeyValueStorage;)V",
        "clearAccessToken",
        "",
        "getCurrentToken",
        "Lcom/vk/api/sdk/auth/VKAccessToken;",
        "isLoggedIn",
        "",
        "login",
        "activity",
        "Landroid/app/Activity;",
        "scopes",
        "",
        "Lcom/vk/api/sdk/auth/VKScope;",
        "onActivityResult",
        "requestCode",
        "",
        "resultCode",
        "data",
        "Landroid/content/Intent;",
        "callback",
        "Lcom/vk/api/sdk/auth/VKAuthCallback;",
        "processResult",
        "Lcom/vk/api/sdk/auth/VKAuthResult;",
        "result",
        "startAuthActivity",
        "params",
        "Lcom/vk/api/sdk/auth/VKAuthParams;",
        "startInternalAuthActivity",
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
.field public static final Companion:Lcom/vk/api/sdk/auth/VKAuthManager$Companion;

.field private static final VK_APP_AUTH_ACTION:Ljava/lang/String; = "com.vkontakte.android.action.SDK_AUTH"

.field private static final VK_APP_AUTH_CODE:I = 0x11a

.field public static final VK_APP_PACKAGE_ID:Ljava/lang/String; = "com.vkontakte.android"

.field public static final VK_AUTH_ERROR:Ljava/lang/String; = "error"

.field public static final VK_EXTRA_TOKEN_DATA:Ljava/lang/String; = "extra-token-data"


# instance fields
.field private final keyValueStorage:Lcom/vk/api/sdk/VKKeyValueStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/vk/api/sdk/auth/VKAuthManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/vk/api/sdk/auth/VKAuthManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/vk/api/sdk/auth/VKAuthManager;->Companion:Lcom/vk/api/sdk/auth/VKAuthManager$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/vk/api/sdk/VKKeyValueStorage;)V
    .locals 1

    const-string v0, "keyValueStorage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vk/api/sdk/auth/VKAuthManager;->keyValueStorage:Lcom/vk/api/sdk/VKKeyValueStorage;

    return-void
.end method

.method private final processResult(Landroid/content/Intent;)Lcom/vk/api/sdk/auth/VKAuthResult;
    .locals 5

    const-string v0, "extra-token-data"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/vk/api/sdk/utils/VKUtils;->explodeQueryString(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "key"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    invoke-virtual {v4, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    move-object p1, v0

    :goto_1
    if-eqz p1, :cond_4

    const-string v0, "error"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    :try_start_0
    new-instance v0, Lcom/vk/api/sdk/auth/VKAuthResult;

    new-instance v1, Lcom/vk/api/sdk/auth/VKAccessToken;

    invoke-direct {v1, p1}, Lcom/vk/api/sdk/auth/VKAccessToken;-><init>(Ljava/util/Map;)V

    const/4 p1, 0x0

    const/4 v3, 0x2

    invoke-direct {v0, v1, p1, v3, v2}, Lcom/vk/api/sdk/auth/VKAuthResult;-><init>(Lcom/vk/api/sdk/auth/VKAccessToken;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "Failed to get VK token"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "VKAuthManager"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    return-object v2
.end method

.method private final startAuthActivity(Landroid/app/Activity;Lcom/vk/api/sdk/auth/VKAuthParams;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.vkontakte.android.action.SDK_AUTH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "com.vkontakte.android"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p2}, Lcom/vk/api/sdk/auth/VKAuthParams;->toExtraBundle()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 p2, 0x11a

    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private final startInternalAuthActivity(Landroid/app/Activity;Lcom/vk/api/sdk/auth/VKAuthParams;)V
    .locals 2

    sget-object v0, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity;->Companion:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$Companion;

    const/16 v1, 0x11a

    invoke-virtual {v0, p1, p2, v1}, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$Companion;->startForAuth(Landroid/app/Activity;Lcom/vk/api/sdk/auth/VKAuthParams;I)V

    return-void
.end method


# virtual methods
.method public final clearAccessToken()V
    .locals 2

    sget-object v0, Lcom/vk/api/sdk/auth/VKAccessToken;->Companion:Lcom/vk/api/sdk/auth/VKAccessToken$Companion;

    iget-object v1, p0, Lcom/vk/api/sdk/auth/VKAuthManager;->keyValueStorage:Lcom/vk/api/sdk/VKKeyValueStorage;

    invoke-virtual {v0, v1}, Lcom/vk/api/sdk/auth/VKAccessToken$Companion;->remove(Lcom/vk/api/sdk/VKKeyValueStorage;)V

    return-void
.end method

.method public final getCurrentToken()Lcom/vk/api/sdk/auth/VKAccessToken;
    .locals 2

    sget-object v0, Lcom/vk/api/sdk/auth/VKAccessToken;->Companion:Lcom/vk/api/sdk/auth/VKAccessToken$Companion;

    iget-object v1, p0, Lcom/vk/api/sdk/auth/VKAuthManager;->keyValueStorage:Lcom/vk/api/sdk/VKKeyValueStorage;

    invoke-virtual {v0, v1}, Lcom/vk/api/sdk/auth/VKAccessToken$Companion;->restore(Lcom/vk/api/sdk/VKKeyValueStorage;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v0

    return-object v0
.end method

.method public final isLoggedIn()Z
    .locals 1

    invoke-virtual {p0}, Lcom/vk/api/sdk/auth/VKAuthManager;->getCurrentToken()Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/vk/api/sdk/auth/VKAccessToken;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final login(Landroid/app/Activity;Ljava/util/Collection;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/Collection<",
            "+",
            "Lcom/vk/api/sdk/auth/VKScope;",
            ">;)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "scopes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/auth/VKAuthParams;

    move-object v7, p1

    check-cast v7, Landroid/content/Context;

    invoke-static {v7}, Lcom/vk/api/sdk/VK;->getAppId(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, v0

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/vk/api/sdk/auth/VKAuthParams;-><init>(ILjava/lang/String;Ljava/util/Collection;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p2, "com.vkontakte.android"

    invoke-static {v7, p2}, Lcom/vk/api/sdk/utils/VKUtils;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "com.vkontakte.android.action.SDK_AUTH"

    invoke-static {v7, p2}, Lcom/vk/api/sdk/utils/VKUtils;->isIntentAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p1, v0}, Lcom/vk/api/sdk/auth/VKAuthManager;->startAuthActivity(Landroid/app/Activity;Lcom/vk/api/sdk/auth/VKAuthParams;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/vk/api/sdk/auth/VKAuthManager;->startInternalAuthActivity(Landroid/app/Activity;Lcom/vk/api/sdk/auth/VKAuthParams;)V

    :goto_0
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;Lcom/vk/api/sdk/auth/VKAuthCallback;)Z
    .locals 2

    const-string v0, "callback"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x11a

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    if-nez p3, :cond_1

    invoke-interface {p4, p1}, Lcom/vk/api/sdk/auth/VKAuthCallback;->onLoginFailed(I)V

    return p1

    :cond_1
    invoke-direct {p0, p3}, Lcom/vk/api/sdk/auth/VKAuthManager;->processResult(Landroid/content/Intent;)Lcom/vk/api/sdk/auth/VKAuthResult;

    move-result-object p3

    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Lcom/vk/api/sdk/auth/VKAuthResult;->isError()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p3}, Lcom/vk/api/sdk/auth/VKAuthResult;->getAccessToken()Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object p2

    if-nez p2, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    iget-object v0, p0, Lcom/vk/api/sdk/auth/VKAuthManager;->keyValueStorage:Lcom/vk/api/sdk/VKKeyValueStorage;

    invoke-virtual {p2, v0}, Lcom/vk/api/sdk/auth/VKAccessToken;->save(Lcom/vk/api/sdk/VKKeyValueStorage;)V

    sget-object p2, Lcom/vk/api/sdk/VK;->INSTANCE:Lcom/vk/api/sdk/VK;

    invoke-virtual {p2}, Lcom/vk/api/sdk/VK;->getApiManager$libapi_sdk_core_release()Lcom/vk/api/sdk/VKApiManager;

    move-result-object p2

    invoke-virtual {p3}, Lcom/vk/api/sdk/auth/VKAuthResult;->getAccessToken()Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vk/api/sdk/auth/VKAccessToken;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/vk/api/sdk/auth/VKAuthResult;->getAccessToken()Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v1

    invoke-virtual {v1}, Lcom/vk/api/sdk/auth/VKAccessToken;->getSecret()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/vk/api/sdk/VKApiManager;->setCredentials(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/vk/api/sdk/auth/VKAuthResult;->getAccessToken()Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object p2

    invoke-interface {p4, p2}, Lcom/vk/api/sdk/auth/VKAuthCallback;->onLogin(Lcom/vk/api/sdk/auth/VKAccessToken;)V

    goto :goto_1

    :cond_4
    :goto_0
    invoke-interface {p4, p1}, Lcom/vk/api/sdk/auth/VKAuthCallback;->onLoginFailed(I)V

    :goto_1
    return p1
.end method
