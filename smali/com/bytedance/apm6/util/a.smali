.class public Lcom/bytedance/apm6/util/a;
.super Ljava/lang/Object;
.source "ApmBaseContext.java"


# static fields
.field private static a:Z

.field private static b:Z

.field private static c:Landroid/app/Application;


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

.method private static a(Landroid/content/Context;)Landroid/app/Application;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    check-cast p0, Landroid/app/Application;

    return-object p0
.end method

.method public static getContext()Landroid/app/Application;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/util/a;->c:Landroid/app/Application;

    return-object v0
.end method

.method public static isDebugMode()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm6/util/a;->a:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/apm6/util/a;->b:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isSystraceMode()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm6/util/a;->b:Z

    return v0
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/bytedance/apm6/util/a;->a(Landroid/content/Context;)Landroid/app/Application;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm6/util/a;->c:Landroid/app/Application;

    :cond_0
    return-void
.end method

.method public static setDebugMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm6/util/a;->a:Z

    return-void
.end method

.method public static setSystraceMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm6/util/a;->b:Z

    return-void
.end method
