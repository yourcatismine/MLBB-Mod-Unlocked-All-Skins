.class public Lcom/ss/android/deviceregister/i;
.super Ljava/lang/Object;
.source "GaidGetter.java"


# static fields
.field private static volatile a:Landroid/util/Pair; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final b:Ljava/lang/String; = "gaid_limited"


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

.method public static clearSp(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "google_aid"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "gaid_limited"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static getGaid(Landroid/content/Context;)Landroid/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/deviceregister/i;->a:Landroid/util/Pair;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/deviceregister/i;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/deviceregister/i;->a:Landroid/util/Pair;

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/utils/d;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/i;->a:Landroid/util/Pair;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/ss/android/deviceregister/i;->a:Landroid/util/Pair;

    return-object p0
.end method

.method public static isInitGaid()Z
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/i;->a:Landroid/util/Pair;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
