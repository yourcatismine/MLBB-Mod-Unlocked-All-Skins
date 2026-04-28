.class public final Lcom/bytedance/crash/util/p;
.super Ljava/lang/Object;
.source "IoUtil.java"


# static fields
.field public static final E2BIG:I = 0x7

.field public static final EACCES:I = 0xd

.field public static final EAGAIN:I = 0xb

.field public static final EBADF:I = 0x9

.field public static final EBUSY:I = 0x10

.field public static final ECHILD:I = 0xa

.field public static final EDOM:I = 0x21

.field public static final EEXIST:I = 0x11

.field public static final EFAULT:I = 0xe

.field public static final EFBIG:I = 0x1b

.field public static final EINTR:I = 0x4

.field public static final EINVAL:I = 0x16

.field public static final EIO:I = 0x5

.field public static final EISDIR:I = 0x15

.field public static final EMFILE:I = 0x18

.field public static final EMLINK:I = 0x1f

.field public static final ENFILE:I = 0x17

.field public static final ENODEV:I = 0x13

.field public static final ENOENT:I = 0x2

.field public static final ENOEXEC:I = 0x8

.field public static final ENOMEM:I = 0xc

.field public static final ENOSPC:I = 0x1c

.field public static final ENOTBLK:I = 0xf

.field public static final ENOTDIR:I = 0x14

.field public static final ENOTTY:I = 0x19

.field public static final ENXIO:I = 0x6

.field public static final EPERM:I = 0x1

.field public static final EPIPE:I = 0x20

.field public static final ERANGE:I = 0x22

.field public static final EROFS:I = 0x1e

.field public static final ESPIPE:I = 0x1d

.field public static final ESRCH:I = 0x3

.field public static final ETXTBSY:I = 0x1a

.field public static final EXDEV:I = 0x12

.field private static a:I

.field private static b:Z

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static catchIOException(Ljava/io/IOException;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_4

    instance-of v0, p0, Landroid/system/ErrnoException;

    if-eqz v0, :cond_4

    check-cast p0, Landroid/system/ErrnoException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "find errnor "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/system/ErrnoException;->errno:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    iget v0, p0, Landroid/system/ErrnoException;->errno:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_3

    const/16 v1, 0x17

    if-eq v0, v1, :cond_2

    const/16 v1, 0x18

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_2
    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    sput p0, Lcom/bytedance/crash/util/p;->a:I

    sget-boolean p0, Lcom/bytedance/crash/util/p;->b:Z

    if-nez p0, :cond_4

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/crash/util/p;->b:Z

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/util/NativeTools;->increaseFdLimit()V

    goto :goto_0

    :cond_3
    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    sput p0, Lcom/bytedance/crash/util/p;->a:I

    :cond_4
    :goto_0
    return-void
.end method

.method public static checkInnerSpace()V
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/util/p;->mayNoSpace()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/af;->getInnerFreeSizeReal()J

    move-result-wide v0

    const-wide/32 v2, 0x1800000

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/util/p;->c:Z

    :cond_0
    return-void
.end method

.method public static close(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static close(Ljava/util/zip/ZipFile;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static mayFDLimit()Z
    .locals 2

    sget v0, Lcom/bytedance/crash/util/p;->a:I

    const/16 v1, 0x18

    if-eq v0, v1, :cond_1

    const/16 v1, 0x17

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static mayNoSpace()Z
    .locals 2

    sget v0, Lcom/bytedance/crash/util/p;->a:I

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    sget-boolean v0, Lcom/bytedance/crash/util/p;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static mkdir(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-void
.end method

.method public static setPermissions(Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    new-instance p0, Lcom/bytedance/crash/jni/a$a;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/bytedance/crash/jni/a$a;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    const/4 p1, 0x1

    aput-object p0, v0, p1

    new-instance p0, Lcom/bytedance/crash/jni/a$a;

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/bytedance/crash/jni/a$a;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    const/4 p1, 0x2

    aput-object p0, v0, p1

    new-instance p0, Lcom/bytedance/crash/jni/a$a;

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {p0, p1, v1}, Lcom/bytedance/crash/jni/a$a;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    const/4 p1, 0x3

    aput-object p0, v0, p1

    const-string p0, "android.os.FileUtils"

    const-string p1, "setPermissions"

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/jni/a;->callStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
