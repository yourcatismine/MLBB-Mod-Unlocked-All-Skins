.class public Lcom/bytedance/watson/assist/file/d;
.super Lcom/bytedance/watson/assist/file/c;
.source "ProcTidStatFile.java"


# direct methods
.method public constructor <init>(J)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "proc/self/task/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "/stat"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/watson/assist/file/c;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected a(Ljava/io/File;)Lcom/bytedance/watson/assist/file/b;
    .locals 1

    new-instance v0, Lcom/bytedance/watson/assist/core/cpu/e;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/core/cpu/e;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/watson/assist/file/d;->a(Ljava/io/File;Lcom/bytedance/watson/assist/core/cpu/e;)Lcom/bytedance/watson/assist/file/b;

    move-result-object p1

    return-object p1
.end method

.method protected a(Ljava/io/File;Lcom/bytedance/watson/assist/core/cpu/e;)Lcom/bytedance/watson/assist/file/b;
    .locals 4

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->openFile(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x10

    if-gt v1, v2, :cond_2

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object p2

    :cond_2
    if-nez p2, :cond_3

    :try_start_1
    new-instance v1, Lcom/bytedance/watson/assist/core/cpu/e;

    invoke-direct {v1}, Lcom/bytedance/watson/assist/core/cpu/e;-><init>()V

    move-object p2, v1

    :cond_3
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/bytedance/watson/assist/core/cpu/e;->setPid(I)V

    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/bytedance/watson/assist/core/cpu/e;->setProcessName(Ljava/lang/String;)V

    const/16 v1, 0xd

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xe

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0xa

    int-to-long v0, v1

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/watson/assist/core/cpu/e;->setCpuTime(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object p2

    :cond_4
    :goto_0
    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object p2

    :catch_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->e(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object p2

    :catchall_0
    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object p2
.end method
