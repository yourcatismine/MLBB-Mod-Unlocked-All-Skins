.class public final Lcom/tiktok/open/sdk/auth/constants/Keys;
.super Ljava/lang/Object;
.source "Keys.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tiktok/open/sdk/auth/constants/Keys$Auth;,
        Lcom/tiktok/open/sdk/auth/constants/Keys$WebAuth;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0008\u00c0\u0002\u0018\u00002\u00020\u0001:\u0002\u0003\u0004B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/auth/constants/Keys;",
        "",
        "()V",
        "Auth",
        "WebAuth",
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
.field public static final INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Keys;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/auth/constants/Keys;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/auth/constants/Keys;-><init>()V

    sput-object v0, Lcom/tiktok/open/sdk/auth/constants/Keys;->INSTANCE:Lcom/tiktok/open/sdk/auth/constants/Keys;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
