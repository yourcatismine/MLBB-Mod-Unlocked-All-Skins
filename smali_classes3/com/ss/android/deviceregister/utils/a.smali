.class public final Lcom/ss/android/deviceregister/utils/a;
.super Ljava/lang/Object;
.source "Cdid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/utils/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "com.ss.android.deviceregister.utils.Cdid"

.field private static final b:Ljava/lang/String; = "cdid"

.field private static c:Lcom/ss/android/deviceregister/utils/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ss/android/deviceregister/utils/f<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ss/android/deviceregister/utils/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ss/android/deviceregister/utils/a$a;-><init>(Lcom/ss/android/deviceregister/utils/a$1;)V

    sput-object v0, Lcom/ss/android/deviceregister/utils/a;->c:Lcom/ss/android/deviceregister/utils/f;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear(Landroid/content/Context;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "com.ss.android.deviceregister.utils.Cdid"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cdid"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p0, Lcom/ss/android/deviceregister/utils/a$a;

    invoke-direct {p0, v1}, Lcom/ss/android/deviceregister/utils/a$a;-><init>(Lcom/ss/android/deviceregister/utils/a$1;)V

    sput-object p0, Lcom/ss/android/deviceregister/utils/a;->c:Lcom/ss/android/deviceregister/utils/f;

    return-void
.end method

.method public static get(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/utils/a;->c:Lcom/ss/android/deviceregister/utils/f;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-virtual {v0, v1}, Lcom/ss/android/deviceregister/utils/f;->get([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
