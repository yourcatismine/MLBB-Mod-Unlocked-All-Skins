.class public Lcom/moba/unityplugin/FTPUploader;
.super Ljava/lang/Object;
.source "FTPUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/FTPUploader$UploadCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MobaGame-FTPUploader"


# instance fields
.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private ftpClient:Lorg/apache/commons/net/ftp/FTPClient;

.field private password:Ljava/lang/String;

.field private port:I

.field private server:Ljava/lang/String;

.field private username:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/FTPUploader;->ftpClient:Lorg/apache/commons/net/ftp/FTPClient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpassword(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/FTPUploader;->password:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetport(Lcom/moba/unityplugin/FTPUploader;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/FTPUploader;->port:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetserver(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/FTPUploader;->server:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetusername(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/FTPUploader;->username:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcompressFile(Lcom/moba/unityplugin/FTPUploader;Ljava/io/File;)Ljava/io/File;
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/FTPUploader;->compressFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$muploadFile(Lcom/moba/unityplugin/FTPUploader;Ljava/lang/String;Ljava/io/InputStream;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/FTPUploader;->uploadFile(Ljava/lang/String;Ljava/io/InputStream;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/FTPUploader;->server:Ljava/lang/String;

    iput p2, p0, Lcom/moba/unityplugin/FTPUploader;->port:I

    iput-object p3, p0, Lcom/moba/unityplugin/FTPUploader;->username:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/FTPUploader;->password:Ljava/lang/String;

    new-instance p1, Lorg/apache/commons/net/ftp/FTPClient;

    invoke-direct {p1}, Lorg/apache/commons/net/ftp/FTPClient;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/FTPUploader;->ftpClient:Lorg/apache/commons/net/ftp/FTPClient;

    const/4 p1, 0x5

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/FTPUploader;->executorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private compressFile(Ljava/io/File;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".zip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x400

    new-array p1, p1, [B

    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, p1, v4, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v1
.end method

.method private uploadFile(Ljava/lang/String;Ljava/io/InputStream;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader;->ftpClient:Lorg/apache/commons/net/ftp/FTPClient;

    invoke-virtual {v0, p1}, Lorg/apache/commons/net/ftp/FTPClient;->storeFileStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1

    const/16 v0, 0x400

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    iget-object p1, p0, Lcom/moba/unityplugin/FTPUploader;->ftpClient:Lorg/apache/commons/net/ftp/FTPClient;

    invoke-virtual {p1}, Lorg/apache/commons/net/ftp/FTPClient;->completePendingCommand()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public declared-synchronized upload(Ljava/lang/String;Ljava/lang/String;ILcom/moba/unityplugin/FTPUploader$UploadCallback;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/moba/unityplugin/FTPUploader$1;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/moba/unityplugin/FTPUploader$1;-><init>(Lcom/moba/unityplugin/FTPUploader;Ljava/lang/String;Lcom/moba/unityplugin/FTPUploader$UploadCallback;Ljava/lang/String;I)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
