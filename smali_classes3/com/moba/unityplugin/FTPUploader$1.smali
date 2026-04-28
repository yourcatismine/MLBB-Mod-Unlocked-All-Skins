.class Lcom/moba/unityplugin/FTPUploader$1;
.super Ljava/lang/Object;
.source "FTPUploader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/FTPUploader;->upload(Ljava/lang/String;Ljava/lang/String;ILcom/moba/unityplugin/FTPUploader$UploadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/FTPUploader;

.field final synthetic val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$maxSize:I

.field final synthetic val$remoteDirectory:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/FTPUploader;Ljava/lang/String;Lcom/moba/unityplugin/FTPUploader$UploadCallback;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    iput-object p2, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$filePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    iput-object p4, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$remoteDirectory:Ljava/lang/String;

    iput p5, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$maxSize:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, "Failed to change remote directory."

    const-string v1, "FTP login failed."

    const-string v2, "FTP server refused connection."

    const-string v3, "Port is empty."

    const-string v4, "File path does not exist."

    const-string v5, "MobaGame-FTPUploader"

    const-string v6, "Failed to upload file: "

    const-string v7, "File uploaded successfully: "

    const-string v8, "Failed to compress file: "

    const-string v9, "FTP connection error: "

    :try_start_0
    new-instance v10, Ljava/io/File;

    iget-object v11, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$filePath:Ljava/lang/String;

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_1

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v0, v4}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_2
    iget-object v4, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v4}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetport(Lcom/moba/unityplugin/FTPUploader;)I

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v0, v3}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_8
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2

    :try_start_3
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_1
    return-void

    :cond_3
    :try_start_4
    iget-object v3, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v3}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v4}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetserver(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;

    move-result-object v4

    iget-object v11, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v11}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetport(Lcom/moba/unityplugin/FTPUploader;)I

    move-result v11

    invoke-virtual {v3, v4, v11}, Lorg/apache/commons/net/ftp/FTPClient;->connect(Ljava/lang/String;I)V

    iget-object v3, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v3}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v3

    invoke-virtual {v3}, Lorg/apache/commons/net/ftp/FTPClient;->getReplyCode()I

    move-result v3

    invoke-static {v3}, Lorg/apache/commons/net/ftp/FTPReply;->isPositiveCompletion(I)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v0, v2}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_8
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_4

    :try_start_5
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_4
    :goto_2
    return-void

    :cond_5
    :try_start_6
    iget-object v2, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v2}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v3}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetusername(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v4}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetpassword(Lcom/moba/unityplugin/FTPUploader;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/apache/commons/net/ftp/FTPClient;->login(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_8
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_6

    :try_start_7
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_6
    :goto_3
    return-void

    :cond_7
    :try_start_8
    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/commons/net/ftp/FTPClient;->enterLocalPassiveMode()V

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/apache/commons/net/ftp/FTPClient;->setFileType(I)Z

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$remoteDirectory:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/commons/net/ftp/FTPClient;->changeWorkingDirectory(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v1, v0}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_8

    :try_start_9
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_4

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_8
    :goto_4
    return-void

    :cond_9
    :try_start_a
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0, v10}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$mcompressFile(Lcom/moba/unityplugin/FTPUploader;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :try_start_b
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    iget v3, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$maxSize:I

    mul-int/lit16 v3, v3, 0x400

    mul-int/lit16 v3, v3, 0x400

    int-to-long v3, v3

    cmp-long v8, v1, v3

    if-lez v8, :cond_b

    const-string v0, "Compressed file size exceeds 20MB."

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onFileUploadFailed(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_a

    :try_start_c
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_5

    goto :goto_5

    :catch_5
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_a
    :goto_5
    return-void

    :cond_b
    :try_start_d
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v3, v2, v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$muploadFile(Lcom/moba/unityplugin/FTPUploader;Ljava/lang/String;Ljava/io/InputStream;)Z

    move-result v3

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    if-nez v3, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v1, v2}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onFileUploadFailed(Ljava/lang/String;)V

    goto :goto_6

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v1, v2}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onFileUploaded(Ljava/lang/String;)V

    :goto_6
    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/commons/net/ftp/FTPClient;->logout()Z

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-interface {v1}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onUploadComplete()V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_e

    :try_start_e
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_9

    goto/16 :goto_8

    :catch_6
    move-exception v0

    :try_start_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onFileUploadFailed(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_d

    :try_start_10
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_7

    goto :goto_7

    :catch_7
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_d
    :goto_7
    return-void

    :catchall_0
    move-exception v0

    goto :goto_9

    :catch_8
    move-exception v0

    :try_start_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->val$callback:Lcom/moba/unityplugin/FTPUploader$UploadCallback;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/moba/unityplugin/FTPUploader$UploadCallback;->onConnectFailed(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_e

    :try_start_12
    iget-object v0, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v0}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_9

    goto :goto_8

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_e
    :goto_8
    return-void

    :goto_9
    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/commons/net/ftp/FTPClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_f

    :try_start_13
    iget-object v1, p0, Lcom/moba/unityplugin/FTPUploader$1;->this$0:Lcom/moba/unityplugin/FTPUploader;

    invoke-static {v1}, Lcom/moba/unityplugin/FTPUploader;->-$$Nest$fgetftpClient(Lcom/moba/unityplugin/FTPUploader;)Lorg/apache/commons/net/ftp/FTPClient;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/commons/net/ftp/FTPClient;->disconnect()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_a

    goto :goto_a

    :catch_a
    move-exception v1

    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :cond_f
    :goto_a
    throw v0
.end method
