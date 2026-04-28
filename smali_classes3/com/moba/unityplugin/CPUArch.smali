.class public Lcom/moba/unityplugin/CPUArch;
.super Ljava/lang/Object;
.source "CPUArch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MobaGame-CPUArch"

.field private static mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const-string/jumbo v0, "unityplugincommon"

    const-string v1, "MobaGame-CPUArch"

    const-string/jumbo v2, "static, CPUArchitecture: "

    sget-object v3, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object v3, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    :try_start_0
    const-class v3, Lcom/moba/unityplugin/CPUArch;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "findLibrary"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v0, v5, v9

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/CPUArch;->nativeGetCPUArchitecture()I

    move-result v0

    if-ne v0, v6, :cond_0

    sget-object v3, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object v3, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    sget-object v3, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object v3, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    goto :goto_0

    :cond_1
    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    sget-object v3, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object v3, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    :cond_2
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "static, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Landroid/content/Context;)I
    .locals 8

    const-string v0, "get, nativeLibraryDir: "

    sget-object v1, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sget-object v2, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v1, v2, :cond_5

    const-string v1, "MobaGame-CPUArch"

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, "get, context is null"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/CPUArch;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_4

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v7, "/lib/x86"

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v7, :cond_1

    :try_start_1
    sget-object p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    :try_start_2
    const-string v5, "/lib/arm64"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v5, :cond_2

    :try_start_3
    sget-object p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_0

    :cond_2
    :try_start_4
    const-string v3, "/lib/arm"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v2, :cond_3

    :try_start_5
    sget-object p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sput-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/4 v3, 0x2

    goto :goto_1

    :catchall_2
    move-exception p0

    const/4 v3, 0x2

    goto :goto_0

    :cond_3
    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_4
    const/4 v3, 0x0

    goto :goto_1

    :catchall_3
    move-exception p0

    const/4 v3, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "get, nativeLibraryDir, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "get, CPUArchitecture: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_5
    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sget-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    if-ne p0, v0, :cond_6

    const/4 v3, 0x1

    goto :goto_2

    :cond_6
    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sget-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    if-ne p0, v0, :cond_7

    const/4 v3, 0x2

    goto :goto_2

    :cond_7
    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sget-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    if-ne p0, v0, :cond_8

    goto :goto_2

    :cond_8
    const/4 v3, 0x0

    :goto_2
    return v3
.end method

.method private static getApplication()Landroid/app/Application;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    move-object v4, v0

    check-cast v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "getApplication"

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    move-object v3, v0

    check-cast v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Application;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getApplication, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MobaGame-CPUArch"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v0
.end method

.method private static getApplicationContext()Landroid/content/Context;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/CPUArch;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getApplicationContext, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGame-CPUArch"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getFolderName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lcom/moba/unityplugin/CPUArch;->get(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string/jumbo p0, "x86"

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    const-string v1, "armeabi-v7a"

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "arm64-v8a"

    goto :goto_1

    :cond_2
    :goto_0
    move-object p0, v1

    :goto_1
    return-object p0
.end method

.method private static native nativeGetCPUArchitecture()I
.end method

.method public static set(I)Z
    .locals 5

    sget-object v0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v0}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->ordinal()I

    move-result v0

    const-string v1, ")"

    const-string v2, "("

    const-string/jumbo v3, "set, iCPUArchitecture: "

    const-string v4, "MobaGame-CPUArch"

    if-eq v0, p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", override to: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v3}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->ordinal()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->fromInt(I)Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", duplicate to: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {p0}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->ordinal()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object p0, Lcom/moba/unityplugin/CPUArch;->mCPUArchitecture:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    sget-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
