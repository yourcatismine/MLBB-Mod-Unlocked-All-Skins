.class public Lcom/benchmark/network/BXNetWorkController;
.super Ljava/lang/Object;
.source "BXNetWorkController.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BXNetWorkController"

.field private static mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/benchmark/network/BXNetWorkController;->mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-interface {v0, p0, p1, p2}, Lcom/benchmark/network/IByteBenchNetWorker;->downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static execute(Lcom/benchmark/network/ByteBenchRequest;)Lcom/benchmark/network/ByteBenchResponse;
    .locals 4

    new-instance v0, Lcom/benchmark/network/ByteBenchResponse;

    invoke-direct {v0}, Lcom/benchmark/network/ByteBenchResponse;-><init>()V

    sget-object v1, Lcom/benchmark/network/BXNetWorkController;->mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;

    const/4 v2, -0x1

    if-eqz v1, :cond_3

    const/4 v3, 0x0

    :try_start_0
    invoke-interface {v1, p0, v0}, Lcom/benchmark/network/IByteBenchNetWorker;->execute(Lcom/benchmark/network/ByteBenchRequest;Lcom/benchmark/network/ByteBenchResponse;)Ljava/io/ByteArrayOutputStream;

    move-result-object v3

    if-nez v3, :cond_1

    iput v2, v0, Lcom/benchmark/network/ByteBenchResponse;->mErrorCode:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    :try_start_1
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_0
    return-object v0

    :cond_1
    :try_start_2
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/benchmark/network/ByteBenchResponse;->mData:Ljava/lang/String;

    const/4 p0, 0x0

    iput p0, v0, Lcom/benchmark/network/ByteBenchResponse;->mErrorCode:I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_4

    :goto_0
    :try_start_3
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    :try_start_4
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/benchmark/network/ByteBenchResponse;->mMessage:Ljava/lang/String;

    iput v2, v0, Lcom/benchmark/network/ByteBenchResponse;->mErrorCode:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_4

    goto :goto_0

    :goto_1
    if-eqz v3, :cond_2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    :cond_2
    throw p0

    :cond_3
    const-string p0, "BXNetWorkController"

    const-string v1, "please init before execute"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iput v2, v0, Lcom/benchmark/network/ByteBenchResponse;->mErrorCode:I

    :catch_3
    :cond_4
    :goto_2
    return-object v0
.end method

.method public static getNetworkClassify()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/benchmark/BXPolicyAdapter;->getNetworkTypePolicy()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init()V
    .locals 1

    sget-object v0, Lcom/benchmark/network/BXNetWorkController;->mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;

    if-nez v0, :cond_0

    new-instance v0, Lcom/benchmark/network/ByteBenchNetWorkImp;

    invoke-direct {v0}, Lcom/benchmark/network/ByteBenchNetWorkImp;-><init>()V

    sput-object v0, Lcom/benchmark/network/BXNetWorkController;->mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;

    :cond_0
    return-void
.end method

.method public static setNetWorkImp(Lcom/benchmark/network/IByteBenchNetWorker;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setNetWorkImp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BXNetWorkController"

    invoke-static {v1, v0}, Lcom/benchmark/tools/BXLogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    sput-object p0, Lcom/benchmark/network/BXNetWorkController;->mNetWorker:Lcom/benchmark/network/IByteBenchNetWorker;

    return-void
.end method
