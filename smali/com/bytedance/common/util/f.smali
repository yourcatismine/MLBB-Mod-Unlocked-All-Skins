.class public Lcom/bytedance/common/util/f;
.super Ljava/lang/Object;
.source "JellyBeanMR1V17Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/f$b;,
        Lcom/bytedance/common/util/f$a;
    }
.end annotation


# static fields
.field static final a:Z = false

.field private static final b:J = 0xf4240L

.field private static c:Lcom/bytedance/common/util/f$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/util/f$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/f$b;-><init>(Lcom/bytedance/common/util/f$1;)V

    sput-object v0, Lcom/bytedance/common/util/f;->c:Lcom/bytedance/common/util/f$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getWebViewDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/f;->c:Lcom/bytedance/common/util/f$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/util/f$a;->getWebViewDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getWebViewScale(Landroid/webkit/WebView;)F
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/f;->c:Lcom/bytedance/common/util/f$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/util/f$a;->getWebViewScale(Landroid/webkit/WebView;)F

    move-result p0

    return p0
.end method

.method public static setMediaPlaybackRequiresUserGesture(Landroid/webkit/WebSettings;Z)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/f;->c:Lcom/bytedance/common/util/f$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/f$a;->setMediaPlaybackRequiresUserGesture(Landroid/webkit/WebSettings;Z)V

    return-void
.end method
