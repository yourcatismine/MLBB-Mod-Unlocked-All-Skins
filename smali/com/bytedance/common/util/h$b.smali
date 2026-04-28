.class Lcom/bytedance/common/util/h$b;
.super Lcom/bytedance/common/util/h$a;
.source "KitKatV19Compat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/util/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/common/util/h$a;-><init>(Lcom/bytedance/common/util/h$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/common/util/h$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/util/h$b;-><init>()V

    return-void
.end method


# virtual methods
.method public setWebContentsDebuggingEnabled(Z)V
    .locals 0

    :try_start_0
    invoke-static {p1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
