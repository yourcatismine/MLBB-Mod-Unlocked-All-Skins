.class public final Lcom/tiktok/open/sdk/share/ShareApi;
.super Ljava/lang/Object;
.source "ShareApi.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tiktok/open/sdk/share/ShareApi$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J(\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\nH\u0002J\u001c\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u000e2\u0006\u0010\u0007\u001a\u00020\u0008H\u0002J\u0010\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0010\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0012\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0007\u001a\u00020\u0008H\u0002J\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cJ\u0018\u0010\u0019\u001a\u00020\u001d2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\nH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/share/ShareApi;",
        "",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "composeUrl",
        "Landroid/net/Uri$Builder;",
        "landOption",
        "Lcom/tiktok/open/sdk/share/model/LandOption;",
        "gaId",
        "",
        "host",
        "endpoint",
        "getHostAndEndpoint",
        "Lkotlin/Pair;",
        "getShareContentAction",
        "mediaContent",
        "Lcom/tiktok/open/sdk/share/model/MediaContent;",
        "getShareContentType",
        "getShareResponseFromIntent",
        "Lcom/tiktok/open/sdk/share/ShareResponse;",
        "intent",
        "Landroid/content/Intent;",
        "openLandOption",
        "",
        "share",
        "Lcom/tiktok/open/sdk/share/model/LaunchResult;",
        "request",
        "Lcom/tiktok/open/sdk/share/ShareRequest;",
        "",
        "packageName",
        "tiktok-open-sdk-share_release"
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

    iput-object p1, p0, Lcom/tiktok/open/sdk/share/ShareApi;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static final synthetic access$composeUrl(Lcom/tiktok/open/sdk/share/ShareApi;Lcom/tiktok/open/sdk/share/model/LandOption;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tiktok/open/sdk/share/ShareApi;->composeUrl(Lcom/tiktok/open/sdk/share/model/LandOption;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getActivity$p(Lcom/tiktok/open/sdk/share/ShareApi;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/tiktok/open/sdk/share/ShareApi;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private final composeUrl(Lcom/tiktok/open/sdk/share/model/LandOption;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;
    .locals 2

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "https"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p3

    const-string p4, "advertising_id"

    invoke-virtual {p3, p4, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    sget-object p3, Lcom/tiktok/open/sdk/share/model/LandOption;->DIRECT_TTPANEL:Lcom/tiktok/open/sdk/share/model/LandOption;

    if-ne p1, p3, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p1

    const-string p3, "locale"

    invoke-virtual {p2, p3, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-string p3, "enableDownload"

    const-string/jumbo p4, "true"

    invoke-virtual {p1, p3, p4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_0
    const-string/jumbo p1, "uri"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p2
.end method

.method private final getHostAndEndpoint(Lcom/tiktok/open/sdk/share/model/LandOption;)Lkotlin/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tiktok/open/sdk/share/model/LandOption;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/tiktok/open/sdk/share/model/LandOption;->DIRECT_TTPANEL:Lcom/tiktok/open/sdk/share/model/LandOption;

    if-ne p1, v0, :cond_0

    new-instance p1, Lkotlin/Pair;

    const-string v0, "developers.tiktok.com"

    const-string v1, "/download/tiktok-app"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_0
    sget-object v0, Lcom/tiktok/open/sdk/share/model/LandOption;->DIRECT_PLAY_STORE:Lcom/tiktok/open/sdk/share/model/LandOption;

    const-string v1, "/bIdt/ikk538qj"

    const-string/jumbo v2, "snssdk1233.onelink.me"

    if-ne p1, v0, :cond_2

    invoke-static {}, Lcom/tiktok/open/sdk/share/model/ShareBetaKt;->getTIKTOK_T_LOCALES()Ljava/util/List;

    move-result-object p1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lkotlin/Pair;

    const-string/jumbo v0, "snssdk1180.onelink.me"

    const-string v1, "/BAuo/4az84vxo"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lkotlin/Pair;

    invoke-direct {p1, v2, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object p1

    :cond_2
    new-instance p1, Lkotlin/Pair;

    invoke-direct {p1, v2, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private final getShareContentAction(Lcom/tiktok/open/sdk/share/model/MediaContent;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/model/MediaContent;->getMediaPaths()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    const-string p1, "android.intent.action.SEND_MULTIPLE"

    goto :goto_0

    :cond_0
    const-string p1, "android.intent.action.SEND"

    :goto_0
    return-object p1
.end method

.method private final getShareContentType(Lcom/tiktok/open/sdk/share/model/MediaContent;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/model/MediaContent;->getMediaType()Lcom/tiktok/open/sdk/share/MediaType;

    move-result-object p1

    sget-object v0, Lcom/tiktok/open/sdk/share/MediaType;->IMAGE:Lcom/tiktok/open/sdk/share/MediaType;

    if-ne p1, v0, :cond_0

    const-string p1, "image/*"

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "video/*"

    :goto_0
    return-object p1
.end method

.method private final openLandOption(Lcom/tiktok/open/sdk/share/model/LandOption;)V
    .locals 13

    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    const-string v1, "getInstance()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/tiktok/open/sdk/share/ShareApi;->getHostAndEndpoint(Lcom/tiktok/open/sdk/share/model/LandOption;)Lkotlin/Pair;

    move-result-object v6

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareApi;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v3

    sget-object v0, Lkotlinx/coroutines/GlobalScope;->INSTANCE:Lkotlinx/coroutines/GlobalScope;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    sget-object v1, Lkotlinx/coroutines/Dispatchers;->INSTANCE:Lkotlinx/coroutines/Dispatchers;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    const/4 v9, 0x0

    new-instance v1, Lcom/tiktok/open/sdk/share/ShareApi$openLandOption$1;

    const/4 v7, 0x0

    move-object v2, v1

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Lcom/tiktok/open/sdk/share/ShareApi$openLandOption$1;-><init>(ILcom/tiktok/open/sdk/share/ShareApi;Lcom/tiktok/open/sdk/share/model/LandOption;Lkotlin/Pair;Lkotlin/coroutines/Continuation;)V

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object v7, v0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final share(Lcom/tiktok/open/sdk/share/ShareRequest;Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->validate()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.ss.android.ugc.aweme.share.SystemShareActivity"

    invoke-direct {v2, p2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->toBundle()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getMediaContent()Lcom/tiktok/open/sdk/share/model/MediaContent;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/tiktok/open/sdk/share/ShareApi;->getShareContentType(Lcom/tiktok/open/sdk/share/model/MediaContent;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getMediaContent()Lcom/tiktok/open/sdk/share/model/MediaContent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tiktok/open/sdk/share/ShareApi;->getShareContentAction(Lcom/tiktok/open/sdk/share/model/MediaContent;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    iget-object p1, p0, Lcom/tiktok/open/sdk/share/ShareApi;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    :catch_0
    return v1
.end method


# virtual methods
.method public final getShareResponseFromIntent(Landroid/content/Intent;)Lcom/tiktok/open/sdk/share/ShareResponse;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    const-string v1, "_aweme_open_sdk_params_type"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_3

    invoke-static {p1}, Lcom/tiktok/open/sdk/share/ShareResponseKt;->toShareResponse(Landroid/os/Bundle;)Lcom/tiktok/open/sdk/share/ShareResponse;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_1
    return-object v0
.end method

.method public final share(Lcom/tiktok/open/sdk/share/ShareRequest;)Lcom/tiktok/open/sdk/share/model/LaunchResult;
    .locals 5

    const-string v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->INSTANCE:Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareApi;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/tiktok/open/sdk/core/appcheck/TikTokAppCheckUtil;->getInstalledTikTokApp(Landroid/content/Context;)Lcom/tiktok/open/sdk/core/appcheck/ITikTokAppCheck;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getLandOption()Lcom/tiktok/open/sdk/share/model/LandOption;

    move-result-object v3

    :goto_0
    if-nez v3, :cond_1

    const/4 v0, -0x1

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/tiktok/open/sdk/share/ShareApi$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/tiktok/open/sdk/share/model/LandOption;->ordinal()I

    move-result v3

    aget v0, v0, v3

    :goto_1
    const/4 v3, 0x1

    const/4 v4, -0x3

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_2

    new-instance p1, Lcom/tiktok/open/sdk/share/model/LaunchResult;

    sget-object v0, Lcom/tiktok/open/sdk/share/model/LandOption;->DEFAULT:Lcom/tiktok/open/sdk/share/model/LandOption;

    invoke-direct {p1, v4, v0}, Lcom/tiktok/open/sdk/share/model/LaunchResult;-><init>(ILcom/tiktok/open/sdk/share/model/LandOption;)V

    return-object p1

    :cond_2
    :try_start_0
    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getLandOption()Lcom/tiktok/open/sdk/share/model/LandOption;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tiktok/open/sdk/share/ShareApi;->openLandOption(Lcom/tiktok/open/sdk/share/model/LandOption;)V

    new-instance v0, Lcom/tiktok/open/sdk/share/model/LaunchResult;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getLandOption()Lcom/tiktok/open/sdk/share/model/LandOption;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/tiktok/open/sdk/share/model/LaunchResult;-><init>(ILcom/tiktok/open/sdk/share/model/LandOption;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    new-instance v0, Lcom/tiktok/open/sdk/share/model/LaunchResult;

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/ShareRequest;->getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getLandOption()Lcom/tiktok/open/sdk/share/model/LandOption;

    move-result-object p1

    invoke-direct {v0, v4, p1}, Lcom/tiktok/open/sdk/share/model/LaunchResult;-><init>(ILcom/tiktok/open/sdk/share/model/LandOption;)V

    :goto_2
    return-object v0

    :cond_3
    invoke-interface {v0}, Lcom/tiktok/open/sdk/core/appcheck/ITikTokAppCheck;->getAppPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/tiktok/open/sdk/share/ShareApi;->share(Lcom/tiktok/open/sdk/share/ShareRequest;Ljava/lang/String;)Z

    new-instance p1, Lcom/tiktok/open/sdk/share/model/LaunchResult;

    invoke-direct {p1, v2, v3, v1, v3}, Lcom/tiktok/open/sdk/share/model/LaunchResult;-><init>(ILcom/tiktok/open/sdk/share/model/LandOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p1
.end method
