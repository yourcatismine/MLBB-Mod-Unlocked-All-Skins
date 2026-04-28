.class public Lcom/bytedance/gameprotect/j;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static a:Landroid/content/Context;

.field private static b:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method static synthetic a()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    return-object v0
.end method

.method private static a(ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(ILjava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Lcom/bytedance/gameprotect/j;->b:Landroid/os/Handler;

    invoke-static {}, Lcom/bytedance/gameprotect/j;->c()V

    invoke-static {}, Lcom/bytedance/gameprotect/j;->d()V

    return-void
.end method

.method public static a(Ljava/lang/Runnable;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/gameprotect/j;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/gameprotect/j;->b:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public static a(Ljava/lang/Runnable;J)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/gameprotect/j;->b:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static b()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    return-object v0
.end method

.method public static c()V
    .locals 3

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    sget-object v1, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v1}, Ltt/g/p/f/n/r;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-static {v2, v1}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-static {v2, v1}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x5

    invoke-static {v2, v1}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    const/16 v1, 0x9

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    invoke-static {}, Ltt/g/p/f/n/s;->a()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->b(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/r;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {v1, v0}, Lcom/bytedance/gameprotect/j;->a(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static d()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/bytedance/gameprotect/j;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.bytedance.gameprotect.profiler"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/bytedance/gameprotect/j$a;

    invoke-direct {v1}, Lcom/bytedance/gameprotect/j$a;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance v0, Lcom/ss/cgpa/NativeDataHelp;

    invoke-direct {v0}, Lcom/ss/cgpa/NativeDataHelp;-><init>()V

    invoke-virtual {v0}, Lcom/ss/cgpa/NativeDataHelp;->stopReport()V

    :goto_0
    return-void
.end method

.method private static e()Z
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
