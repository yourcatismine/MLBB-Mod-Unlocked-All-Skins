.class public Lcom/bytedance/apm6/cpu/c;
.super Ljava/lang/Object;
.source "CgroupFetcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/c$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = ":cpuset:"

.field private static final b:Ljava/lang/String; = ":cpu:"

.field private static final c:Ljava/lang/String; = "/bg_non_interactive"

.field private static final d:Ljava/lang/String; = "/background"

.field private static final e:Ljava/lang/String; = "/"

.field private static final f:Ljava/lang/String; = "/top-app"

.field private static final g:Ljava/lang/String; = "/foreground"

.field private static final h:Ljava/lang/String; = "/background"

.field private static final i:Ljava/lang/String; = "/"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGroupLevel()Lcom/bytedance/apm6/cpu/c$a;
    .locals 5

    const-string v0, "/proc/"

    :try_start_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/cgroup"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x64

    invoke-direct {v0, v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    move-object v2, v1

    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    const-string v4, ":cpuset:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    const-string v4, ":cpu:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->UNKNOWN:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "/background"

    const-string v4, "/"

    if-nez v0, :cond_8

    :try_start_2
    const-string v0, "/top-app"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->TOP_APP:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_4
    const-string v0, "/foreground"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->FOREGROUND:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_5
    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->UNKNOWN:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_7
    :goto_2
    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->BACKGROUND:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_8
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->FOREGROUND:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0

    :cond_9
    const-string v0, "/bg_non_interactive"

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->BACKGROUND:Lcom/bytedance/apm6/cpu/c$a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v0

    :catchall_0
    :cond_b
    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->UNKNOWN:Lcom/bytedance/apm6/cpu/c$a;

    return-object v0
.end method
