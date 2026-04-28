.class public final Lcom/tiktok/open/sdk/auth/constants/Constants;
.super Ljava/lang/Object;
.source "Constants.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/auth/constants/Constants;",
        "",
        "()V",
        "AUTH_REQUEST",
        "",
        "AUTH_RESPONSE",
        "WEB_AUTH_ENDPOINT",
        "",
        "WEB_AUTH_HOST",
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


# static fields
.field public static final AUTH_REQUEST:I = 0x1

.field public static final AUTH_RESPONSE:I = 0x2

.field public static final INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Constants;

.field public static final WEB_AUTH_ENDPOINT:Ljava/lang/String; = "/v2/auth/authorize"

.field public static final WEB_AUTH_HOST:Ljava/lang/String; = "www.tiktok.com"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/auth/constants/Constants;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/auth/constants/Constants;-><init>()V

    sput-object v0, Lcom/tiktok/open/sdk/auth/constants/Constants;->INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Constants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
