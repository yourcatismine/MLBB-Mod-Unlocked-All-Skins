.class public Lcom/ss/android/deviceregister/core/c;
.super Ljava/lang/Object;
.source "PrivateAgreement.java"


# static fields
.field private static final a:Ljava/lang/String; = "_install_started_v2"

.field private static final b:Ljava/lang/String; = "ug_install_settings_pref"

.field private static c:Z

.field private static d:Lcom/ss/android/deviceregister/utils/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ss/android/deviceregister/utils/f<",
            "Landroid/content/SharedPreferences;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/android/deviceregister/core/c$1;

    invoke-direct {v0}, Lcom/ss/android/deviceregister/core/c$1;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/core/c;->d:Lcom/ss/android/deviceregister/utils/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/core/c;->d:Lcom/ss/android/deviceregister/utils/f;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-virtual {v0, v1}, Lcom/ss/android/deviceregister/utils/f;->get([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic a()Lcom/ss/android/deviceregister/utils/f;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/c;->d:Lcom/ss/android/deviceregister/utils/f;

    return-object v0
.end method

.method public static hasAccept(Landroid/content/Context;)Z
    .locals 3

    invoke-static {}, Lcom/ss/android/deviceregister/j;->isI18n()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    sget-boolean v2, Lcom/ss/android/deviceregister/core/c;->c:Z

    if-eqz v2, :cond_2

    return v1

    :cond_2
    invoke-static {p0}, Lcom/ss/android/deviceregister/core/c;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "_install_started_v2"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static setAccepted(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ss/android/deviceregister/core/c;->c:Z

    new-instance v0, Lcom/ss/android/deviceregister/core/c$2;

    invoke-direct {v0, p0}, Lcom/ss/android/deviceregister/core/c$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/bytedance/common/utility/concurrent/e;->submitRunnable(Ljava/lang/Runnable;)V

    return-void
.end method
