.class public Lcom/bytedance/common/util/c;
.super Ljava/lang/Object;
.source "HoneyCombV11Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/c$a;
    }
.end annotation


# static fields
.field static a:Ljava/lang/reflect/Method;

.field static b:Ljava/lang/reflect/Method;

.field static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()V
    .locals 4

    sget-boolean v0, Lcom/bytedance/common/util/c;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/common/util/c;->c:Z

    :try_start_0
    const-class v0, Landroid/webkit/WebView;

    const-string v1, "onPause"

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/bytedance/common/util/c;->a:Ljava/lang/reflect/Method;

    const-class v0, Landroid/webkit/WebView;

    const-string v1, "onResume"

    move-object v3, v2

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/bytedance/common/util/c;->b:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static getContext(Landroid/content/Context;Landroid/app/AlertDialog$Builder;)Landroid/content/Context;
    .locals 0

    invoke-static {p1}, Lcom/bytedance/common/util/c$a;->getContext(Landroid/app/AlertDialog$Builder;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static getLargeMemoryClass(Landroid/app/ActivityManager;)I
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/common/util/c$a;->getLargeMemoryClass(Landroid/app/ActivityManager;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, -0x1

    return p0
.end method

.method public static pauseWebView(Landroid/webkit/WebView;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/common/util/c$a;->pauseWebView(Landroid/webkit/WebView;)V

    return-void
.end method

.method public static resumeWebView(Landroid/webkit/WebView;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/common/util/c$a;->resumeWebView(Landroid/webkit/WebView;)V

    return-void
.end method

.method public static setDisplayZoomControl(Landroid/webkit/WebSettings;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/common/util/c$a;->setDisplayZoomControl(Landroid/webkit/WebSettings;Z)V

    return-void
.end method
