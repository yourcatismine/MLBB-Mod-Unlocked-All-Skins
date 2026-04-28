.class public Lcom/bytedance/common/util/i;
.super Ljava/lang/Object;
.source "LollipopV21Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/i$b;,
        Lcom/bytedance/common/util/i$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/common/util/i$a;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    new-instance v0, Lcom/bytedance/common/util/i$b;

    invoke-direct {v0, v2}, Lcom/bytedance/common/util/i$b;-><init>(Lcom/bytedance/common/util/i$1;)V

    sput-object v0, Lcom/bytedance/common/util/i;->a:Lcom/bytedance/common/util/i$a;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/common/util/i$a;

    invoke-direct {v0, v2}, Lcom/bytedance/common/util/i$a;-><init>(Lcom/bytedance/common/util/i$1;)V

    sput-object v0, Lcom/bytedance/common/util/i;->a:Lcom/bytedance/common/util/i$a;

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/i;->a:Lcom/bytedance/common/util/i$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/i$a;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    return-void
.end method

.method public static setMixedContentMode(Landroid/webkit/WebSettings;I)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/i;->a:Lcom/bytedance/common/util/i$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/i$a;->setMixedContentMode(Landroid/webkit/WebSettings;I)V

    return-void
.end method
