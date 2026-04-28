.class public Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static context:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 2

    move-object v0, p0

    move-object v1, v0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onContext(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8

    move-object v0, p0

    move-object v1, p1

    sget-object v3, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;->context:Landroid/content/Context;

    if-eqz v3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move-object v3, v0

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    sput-object v3, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;->context:Landroid/content/Context;

    move-object v3, v0

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v4, 0x2

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    move v2, v3

    :goto_1
    move v3, v2

    if-eqz v3, :cond_0

    move-object v3, v0

    :try_start_0
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    move-object v4, v1

    const/16 v5, 0x80

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    sget-object v3, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;->context:Landroid/content/Context;

    move-object v4, v1

    invoke-static {v3, v4}, Lcom/idragoncheats/studiopro/adrt/ADRTSender;->onContext(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/Thread;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    new-instance v5, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;

    move-object v7, v5

    move-object v5, v7

    move-object v6, v7

    invoke-direct {v6}, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;-><init>()V

    const-string v6, "LogCat"

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    move v2, v3

    goto :goto_1

    :catch_0
    move-exception v3

    move-object v0, v3

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 9

    move-object v0, p0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    const-string v5, "logcat -v threadtime"

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v4

    move-object v1, v4

    new-instance v4, Ljava/io/BufferedReader;

    move-object v2, v4

    new-instance v4, Ljava/io/InputStreamReader;

    move-object v3, v4

    move-object v4, v3

    move-object v5, v1

    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object v4, v2

    move-object v5, v3

    const/16 v6, 0x14

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    :goto_0
    move-object v4, v2

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    move-object v4, v3

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    const/4 v6, 0x0

    move-object v7, v3

    aput-object v7, v5, v6

    invoke-static {v4}, Lcom/idragoncheats/studiopro/adrt/ADRTSender;->sendLogcatLines([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    move-object v2, v4

    :cond_0
    return-void
.end method
