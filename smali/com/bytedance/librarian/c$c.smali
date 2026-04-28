.class Lcom/bytedance/librarian/c$c;
.super Ljava/lang/Object;
.source "LibrarianImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/librarian/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/librarian/c;

.field private b:Ljava/io/RandomAccessFile;

.field private c:Ljava/nio/channels/FileLock;

.field private d:Ljava/nio/channels/FileChannel;

.field private e:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/bytedance/librarian/c;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/librarian/c$c;->e:Ljava/io/File;

    return-void
.end method


# virtual methods
.method a()V
    .locals 5

    const-string v0, "acquired on lock "

    const-string v1, "blocking on lock "

    new-instance v2, Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lcom/bytedance/librarian/c$c;->e:Ljava/io/File;

    const-string v4, "rw"

    invoke-direct {v2, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/bytedance/librarian/c$c;->b:Ljava/io/RandomAccessFile;

    :try_start_0
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/librarian/c$c;->d:Ljava/nio/channels/FileChannel;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    invoke-static {v2}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;)Lcom/bytedance/librarian/d;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->e:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/bytedance/librarian/d;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->d:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/librarian/c$c;->c:Ljava/nio/channels/FileLock;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    invoke-static {v1}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;)Lcom/bytedance/librarian/d;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/librarian/c$c;->e:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/librarian/d;->a(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    iget-object v2, p0, Lcom/bytedance/librarian/c$c;->d:Ljava/nio/channels/FileChannel;

    invoke-static {v1, v2}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;Ljava/io/Closeable;)V

    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v0

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    iget-object v2, p0, Lcom/bytedance/librarian/c$c;->b:Ljava/io/RandomAccessFile;

    invoke-static {v1, v2}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;Ljava/io/Closeable;)V

    throw v0
.end method

.method b()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/librarian/c$c;->c:Ljava/nio/channels/FileLock;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/nio/channels/FileLock;->release()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    invoke-static {v0}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;)Lcom/bytedance/librarian/d;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "released lock "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/librarian/c$c;->e:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/librarian/d;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->d:Ljava/nio/channels/FileChannel;

    invoke-static {v0, v1}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;Ljava/io/Closeable;)V

    iget-object v0, p0, Lcom/bytedance/librarian/c$c;->a:Lcom/bytedance/librarian/c;

    iget-object v1, p0, Lcom/bytedance/librarian/c$c;->b:Ljava/io/RandomAccessFile;

    invoke-static {v0, v1}, Lcom/bytedance/librarian/c;->a(Lcom/bytedance/librarian/c;Ljava/io/Closeable;)V

    return-void
.end method
