.class public final Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;
.super Ljava/lang/Object;
.source "Keys.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tiktok/open/sdk/auth/constants/Keys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Auth"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\n\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;",
        "",
        "()V",
        "AUTH_CODE",
        "",
        "AUTH_ERROR",
        "AUTH_ERROR_DESCRIPTION",
        "CLIENT_KEY",
        "CODE_CHALLENGE",
        "GRANTED_PERMISSION",
        "LANGUAGE",
        "REDIRECT_URI",
        "SCOPE",
        "STATE",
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
.field public static final AUTH_CODE:Ljava/lang/String; = "_bytedance_params_authcode"

.field public static final AUTH_ERROR:Ljava/lang/String; = "_bytedance_params_auth_error"

.field public static final AUTH_ERROR_DESCRIPTION:Ljava/lang/String; = "_bytedance_params_auth_error_description"

.field public static final CLIENT_KEY:Ljava/lang/String; = "_bytedance_params_client_key"

.field public static final CODE_CHALLENGE:Ljava/lang/String; = "_bytedance_params_code_challenge"

.field public static final GRANTED_PERMISSION:Ljava/lang/String; = "_bytedance_params_granted_permission"

.field public static final INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;

.field public static final LANGUAGE:Ljava/lang/String; = "language"

.field public static final REDIRECT_URI:Ljava/lang/String; = "_bytedance_params_redirect_uri"

.field public static final SCOPE:Ljava/lang/String; = "_bytedance_params_scope"

.field public static final STATE:Ljava/lang/String; = "_bytedance_params_state"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;-><init>()V

    sput-object v0, Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;->INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
