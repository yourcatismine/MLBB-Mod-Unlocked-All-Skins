.class public final Lcom/tiktok/open/sdk/auth/AuthApi;
.super Ljava/lang/Object;
.source "AuthApi.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;,
        Lcom/tiktok/open/sdk/auth/AuthApi$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001:\u0001\u0015B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0018\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nJ\u0018\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u00082\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u001a\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u000eJ\u0010\u0010\u0014\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/auth/AuthApi;",
        "",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "authorize",
        "",
        "request",
        "Lcom/tiktok/open/sdk/auth/AuthRequest;",
        "authMethod",
        "Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;",
        "authorizeNative",
        "authRequest",
        "authorizeAppPackageName",
        "",
        "getAuthResponseFromIntent",
        "Lcom/tiktok/open/sdk/auth/AuthResponse;",
        "intent",
        "Landroid/content/Intent;",
        "redirectUrl",
        "launchChromeTab",
        "AuthMethod",
        "tiktok-open-sdk-auth_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tiktok/open/sdk/auth/AuthApi;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static synthetic authorize$default(Lcom/tiktok/open/sdk/auth/AuthApi;Lcom/tiktok/open/sdk/auth/AuthRequest;Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    sget-object p2, Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;->TikTokApp:Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tiktok/open/sdk/auth/AuthApi;->authorize(Lcom/tiktok/open/sdk/auth/AuthRequest;Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;)Z

    move-result p0

    return p0
.end method

.method private final authorizeNative(Lcom/tiktok/open/sdk/auth/AuthRequest;Ljava/lang/String;)Z
    .locals 6

    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthRequest;->validate()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthRequest;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v3, Landroid/content/ComponentName;

    sget-object v4, Lcom/tiktok/open/sdk/core/utils/AppUtils;->INSTANCE:Lcom/tiktok/open/sdk/core/utils/AppUtils;

    const-string v5, "openauthorize.AwemeAuthorizedActivity"

    invoke-virtual {v4, p2, v5}, Lcom/tiktok/open/sdk/core/utils/AppUtils;->concatPackageAndClassPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p2, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    :try_start_0
    iget-object p1, p0, Lcom/tiktok/open/sdk/auth/AuthApi;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v1, 0x0

    :goto_1
    return v1

    :cond_2
    :goto_2
    return v2
.end method

.method private final launchChromeTab(Lcom/tiktok/open/sdk/auth/AuthRequest;)Z
    .locals 6

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthRequest;->validate()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    new-instance v0, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    invoke-direct {v0}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;-><init>()V

    invoke-virtual {v0}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->build()Landroidx/browser/customtabs/CustomTabsIntent;

    move-result-object v0

    const-string v1, "builder.build()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tiktok/open/sdk/auth/AuthApi;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    sget-object v2, Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;->INSTANCE:Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;

    iget-object v3, p0, Lcom/tiktok/open/sdk/auth/AuthApi;->activity:Landroid/app/Activity;

    move-object v4, v3

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v5, "activity.packageName"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4, p1, v3}, Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;->composeLoadUrl(Landroid/content/Context;Lcom/tiktok/open/sdk/auth/AuthRequest;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroidx/browser/customtabs/CustomTabsIntent;->launchUrl(Landroid/content/Context;Landroid/net/Uri;)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public final authorize(Lcom/tiktok/open/sdk/auth/AuthRequest;Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;)Z
    .locals 10

    const-string v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "authMethod"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/auth/AuthRequest;->getScope()Ljava/lang/String;

    move-result-object v3

    const-string v4, " "

    const-string v5, ""

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3d

    const/4 v9, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v9}, Lcom/tiktok/open/sdk/auth/AuthRequest;->copy$default(Lcom/tiktok/open/sdk/auth/AuthRequest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/tiktok/open/sdk/auth/AuthRequest;

    move-result-object p1

    sget-object v0, Lcom/tiktok/open/sdk/auth/AuthApi$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/tiktok/open/sdk/auth/AuthApi$AuthMethod;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    invoke-direct {p0, p1}, Lcom/tiktok/open/sdk/auth/AuthApi;->launchChromeTab(Lcom/tiktok/open/sdk/auth/AuthRequest;)Z

    move-result p1

    goto :goto_0

    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_1
    sget-object p2, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->INSTANCE:Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;

    iget-object v0, p0, Lcom/tiktok/open/sdk/auth/AuthApi;->activity:Landroid/app/Activity;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p2, v0}, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->getInstalledTikTokApp(Landroid/content/Context;)Lcom/tiktok/open/sdk/core/appcheck/ITikTokAppCheck;

    move-result-object p2

    if-nez p2, :cond_2

    invoke-direct {p0, p1}, Lcom/tiktok/open/sdk/auth/AuthApi;->launchChromeTab(Lcom/tiktok/open/sdk/auth/AuthRequest;)Z

    move-result p1

    :goto_0
    return p1

    :cond_2
    invoke-interface {p2}, Lcom/tiktok/open/sdk/core/appcheck/ITikTokAppCheck;->getAppPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/tiktok/open/sdk/auth/AuthApi;->authorizeNative(Lcom/tiktok/open/sdk/auth/AuthRequest;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final getAuthResponseFromIntent(Landroid/content/Intent;Ljava/lang/String;)Lcom/tiktok/open/sdk/auth/AuthResponse;
    .locals 5

    const-string v0, "redirectUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v2, 0x2

    if-nez v1, :cond_1

    :goto_0
    move-object p2, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    invoke-static {v3, p2, v4, v2, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    :goto_1
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p1, Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;->INSTANCE:Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;

    invoke-static {p1, v1, v0, v2, v0}, Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;->parseRedirectUriToAuthResponse$default(Lcom/tiktok/open/sdk/auth/webauth/WebAuthHelper;Landroid/net/Uri;Landroid/os/Bundle;ILjava/lang/Object;)Lcom/tiktok/open/sdk/auth/AuthResponse;

    move-result-object p1

    return-object p1

    :cond_3
    if-nez p1, :cond_4

    move-object p2, v0

    goto :goto_2

    :cond_4
    const-string p2, "_bytedance_params_type"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :goto_2
    if-nez p2, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ne p2, v2, :cond_6

    invoke-static {p1}, Lcom/tiktok/open/sdk/auth/AuthResponseKt;->toAuthResponse(Landroid/os/Bundle;)Lcom/tiktok/open/sdk/auth/AuthResponse;

    move-result-object p1

    return-object p1

    :cond_6
    :goto_3
    return-object v0
.end method
