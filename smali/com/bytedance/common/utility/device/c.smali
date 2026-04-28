.class public final Lcom/bytedance/common/utility/device/c;
.super Ljava/lang/Object;
.source "SystemPropertiesUtils.java"


# static fields
.field private static final a:Ljava/lang/String; = "SystemPropertiesUtils"

.field private static b:Lcom/bytedance/common/utility/device/b; = null

.field public static volatile hasProxy:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/common/utility/device/b;

    invoke-direct {v0}, Lcom/bytedance/common/utility/device/b;-><init>()V

    sput-object v0, Lcom/bytedance/common/utility/device/c;->b:Lcom/bytedance/common/utility/device/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSystemProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    sget-boolean v0, Lcom/bytedance/common/utility/device/c;->hasProxy:Z

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/bytedance/common/utility/device/c;->b:Lcom/bytedance/common/utility/device/b;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/utility/device/b;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "SystemPropertiesUtils"

    const-string v2, "android.os.SystemProperties reflect fail."

    invoke-static {v1, v2, v0}, Lcom/bytedance/common/utility/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lcom/bytedance/common/utility/device/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/common/utility/device/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
