.class public Lcom/moba/unityplugin/SDKImageHelper;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"


# static fields
.field private static final IMAGE_UNSPECIFIED:Ljava/lang/String; = "image/*"

.field private static final SAVE_FILE_NAME:Ljava/lang/String; = "sdk_image.jpg"

.field private static final SAVE_HDFILE_NAME:Ljava/lang/String; = "sdk_image_hd.jpg"

.field private static final SAVE_ORIGIN_BACKUP_NAME:Ljava/lang/String; = "sdk_image_origin_backup.jpg"

.field private static final SAVE_ORIGIN_NAME:Ljava/lang/String; = "sdk_image_origin.jpg"

.field private static TAG:Ljava/lang/String; = "SDKImageHelper"

.field public static final V:I = 0x1

.field private static mActivity:Landroid/app/Activity; = null

.field private static mCropFile:Ljava/io/File; = null

.field private static mCropFileUri:Landroid/net/Uri; = null

.field private static mCropHDImage:Z = false

.field private static mCropSize:I = 0x96

.field private static mDisableCrop:Z = false

.field private static mGameObjectName:Ljava/lang/String; = "SDKImageHelper"

.field private static mSaveDir:Ljava/lang/String; = ""

.field private static mScale:F = 1.0f

.field private static mTempFile:Ljava/io/File;

.field private static mTempUri:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmSaveDir()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmScale()F
    .locals 1

    sget v0, Lcom/moba/unityplugin/SDKImageHelper;->mScale:F

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmTempFile()Ljava/io/File;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mTempFile:Ljava/io/File;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smreportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/SDKImageHelper;->sendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BitmapFrameImage(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long v1, p2

    const/4 p2, 0x3

    invoke-virtual {p0, v1, v2, p2}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p2, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_0

    :catchall_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    :try_start_5
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method

.method public static BitmapFrameImage(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance p0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long v1, p2

    const/4 p2, 0x3

    invoke-virtual {p0, v1, v2, p2}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    if-le v1, p3, :cond_0

    int-to-float p3, p3

    int-to-float v3, v1

    :goto_0
    div-float/2addr p3, v3

    goto :goto_1

    :cond_0
    if-le v2, v1, :cond_1

    if-le v2, p3, :cond_1

    int-to-float p3, p3

    int-to-float v3, v2

    goto :goto_0

    :cond_1
    const/high16 p3, 0x3f800000    # 1.0f

    :goto_1
    int-to-float v1, v1

    mul-float v1, v1, p3

    float-to-int v1, v1

    int-to-float v2, v2

    mul-float v2, v2, p3

    float-to-int p3, v2

    const/4 v2, 0x1

    invoke-static {p2, v1, p3, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p3

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p3, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    throw p0

    :cond_3
    :goto_3
    :try_start_5
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_4
    return-void
.end method

.method public static BitmapcreateImage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {v1, v0, v2, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_0

    :catchall_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    :try_start_5
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method

.method public static BitmapcreateImage(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance p0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-le v2, v3, :cond_0

    if-le v2, p2, :cond_0

    int-to-float p2, p2

    int-to-float v4, v2

    :goto_0
    div-float/2addr p2, v4

    goto :goto_1

    :cond_0
    if-le v3, v2, :cond_1

    if-le v3, p2, :cond_1

    int-to-float p2, p2

    int-to-float v4, v3

    goto :goto_0

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_1
    int-to-float v2, v2

    mul-float v2, v2, p2

    float-to-int v2, v2

    int-to-float v3, v3

    mul-float v3, v3, p2

    float-to-int p2, v3

    const/4 v3, 0x1

    invoke-static {v1, v2, p2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p2, v0, v2, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    throw p0

    :cond_3
    :goto_3
    :try_start_5
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_4
    return-void
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sput-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mGameObjectName:Ljava/lang/String;

    return-void
.end method

.method public static OpenAlbum(Ljava/lang/String;ZIZF)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    sput-boolean p1, Lcom/moba/unityplugin/SDKImageHelper;->mCropHDImage:Z

    sput-boolean p3, Lcom/moba/unityplugin/SDKImageHelper;->mDisableCrop:Z

    sput p4, Lcom/moba/unityplugin/SDKImageHelper;->mScale:F

    if-eqz p1, :cond_0

    sput p2, Lcom/moba/unityplugin/SDKImageHelper;->mCropSize:I

    :cond_0
    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    const-string p2, "\\"

    invoke-virtual {p0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, p1

    const/4 p3, 0x0

    invoke-virtual {p0, p3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    :cond_2
    :try_start_0
    new-instance p0, Landroid/content/Intent;

    const-string p2, "android.intent.action.PICK"

    const/4 p3, 0x0

    invoke-direct {p0, p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string p3, "image/*"

    invoke-virtual {p0, p2, p3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_3

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3
    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    new-instance p2, Lcom/moba/unityplugin/SDKImageHelper$2;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/SDKImageHelper$2;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "OpenAlbum, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const-string p1, "OpenAlbum"

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "SDKImgHelper"

    invoke-static {p2, p1, p0}, Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static SetImageHelper(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mGameObjectName:Ljava/lang/String;

    return-void
.end method

.method public static TakePhoto(Ljava/lang/String;ZIZF)V
    .locals 1

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    sput-boolean p1, Lcom/moba/unityplugin/SDKImageHelper;->mCropHDImage:Z

    sput-boolean p3, Lcom/moba/unityplugin/SDKImageHelper;->mDisableCrop:Z

    sput p4, Lcom/moba/unityplugin/SDKImageHelper;->mScale:F

    if-eqz p1, :cond_0

    sput p2, Lcom/moba/unityplugin/SDKImageHelper;->mCropSize:I

    :cond_0
    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    const-string p2, "\\"

    invoke-virtual {p0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, p1

    const/4 p3, 0x0

    invoke-virtual {p0, p3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    :cond_2
    :try_start_0
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    const-string/jumbo p2, "temp_image.jpg"

    invoke-static {p0, p2}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mTempFile:Ljava/io/File;

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p0}, Lcom/moba/unityplugin/AndroidUtile;->GetFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    new-instance p0, Landroid/content/Intent;

    const-string p2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {p0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "output"

    sget-object p3, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    invoke-virtual {p0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_3

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3
    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/high16 p2, 0x10000

    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    sget-object p3, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sget-object p4, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    const/4 v0, 0x3

    invoke-virtual {p3, p2, p4, v0}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_0

    :cond_4
    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    new-instance p2, Lcom/moba/unityplugin/SDKImageHelper$1;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/SDKImageHelper$1;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "TakePhoto, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const-string p1, "TakePhoto"

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "SDKImgHelper"

    invoke-static {p2, p1, p0}, Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public static onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/moba/unityplugin/SDKImageHelper$3;-><init>(IILandroid/content/Intent;)V

    const-wide/16 p0, 0x3c

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static onGetOriginPhoto()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$5;

    invoke-direct {v1}, Lcom/moba/unityplugin/SDKImageHelper$5;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static postOnActivityResult(IILandroid/content/Intent;)V
    .locals 8

    const-string v0, "  length:"

    const-string/jumbo v1, "sdk_image_hd.jpg"

    const-string v2, "   exist:"

    const-string/jumbo v3, "sdk_image.jpg"

    const-string v4, "postOnActivityResult_Utile.PHOTORESULT, path:"

    const-string v5, "onActivityResult, requestCode: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_0

    sget-object v6, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", resultCode: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", data: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    const/16 p1, 0xb

    if-ne p0, p1, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    const-string p1, "onActivityResult, requestCode: Utile.PHOTOHRAPH"

    invoke-static {p0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-boolean p0, Lcom/moba/unityplugin/SDKImageHelper;->mDisableCrop:Z

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->onGetOriginPhoto()V

    goto/16 :goto_1

    :cond_3
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    invoke-static {p0}, Lcom/moba/unityplugin/SDKImageHelper;->startPhotoZoom(Landroid/net/Uri;)V

    goto/16 :goto_1

    :cond_4
    const/16 p1, 0xc

    if-ne p0, p1, :cond_9

    if-eqz p2, :cond_8

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    const-string p1, "onActivityResult, requestCode: Utile.PHOTOZOOM"

    invoke-static {p0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mTempFile:Ljava/io/File;

    if-nez p1, :cond_6

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    const-string/jumbo p2, "temp_image.jpg"

    invoke-static {p1, p2}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    sput-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mTempFile:Ljava/io/File;

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/moba/unityplugin/AndroidUtile;->GetFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    sput-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    :cond_6
    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    invoke-static {p1, p0, p2}, Lcom/moba/unityplugin/MediaUtil;->copyFile(Landroid/app/Activity;Landroid/net/Uri;Landroid/net/Uri;)Z

    sget-boolean p0, Lcom/moba/unityplugin/SDKImageHelper;->mDisableCrop:Z

    if-eqz p0, :cond_7

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->onGetOriginPhoto()V

    goto/16 :goto_1

    :cond_7
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mTempUri:Landroid/net/Uri;

    invoke-static {p0}, Lcom/moba/unityplugin/SDKImageHelper;->startPhotoZoom(Landroid/net/Uri;)V

    goto/16 :goto_1

    :cond_8
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_d

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    const-string p1, "onActivityResult, requestCode: Utile.PHOTOZOOM, data is null"

    invoke-static {p0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_9
    const/16 p1, 0xd

    if-ne p0, p1, :cond_d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    sget-boolean p2, Lcom/moba/unityplugin/SDKImageHelper;->mCropHDImage:Z

    if-eqz p2, :cond_a

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mCropFileUri:Landroid/net/Uri;

    const/16 v2, 0x96

    invoke-static {p2, v0, v2, v2}, Lcom/moba/unityplugin/MediaUtil;->getBitmapFromUri(Landroid/app/Activity;Landroid/net/Uri;II)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/moba/unityplugin/MediaUtil;->saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;)Z

    goto :goto_0

    :cond_a
    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/moba/unityplugin/MediaUtil;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_b

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_0
    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mGameObjectName:Ljava/lang/String;

    const-string p2, "OnGetImage"

    invoke-static {p1, p2, p0}, Lcom/moba/unityplugin/SDKImageHelper;->sendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean p0, Lcom/moba/unityplugin/SDKImageHelper;->mCropHDImage:Z

    if-eqz p0, :cond_d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    sget-object p2, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/moba/unityplugin/MediaUtil;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->mGameObjectName:Ljava/lang/String;

    const-string p2, "OnGetHDImage"

    invoke-static {p1, p2, p0}, Lcom/moba/unityplugin/SDKImageHelper;->sendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_c

    sget-object p1, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult, Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    const-string p1, "onActivityResult"

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "SDKImgHelper"

    invoke-static {p2, p1, p0}, Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_1
    return-void
.end method

.method private static reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/moba/unityplugin/SDKImageHelper$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static sendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/moba/unityplugin/SDKImageHelper$7;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static startPhotoZoom(Landroid/net/Uri;)V
    .locals 6

    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mSaveDir:Ljava/lang/String;

    const-string v1, "crop_image.jpg"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mCropFile:Ljava/io/File;

    sget-object v1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/AndroidUtile;->GetFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/SDKImageHelper;->mCropFileUri:Landroid/net/Uri;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.camera.action.CROP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-lt v1, v2, :cond_0

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_0
    const-string v1, "image/*"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "output"

    sget-object v2, Lcom/moba/unityplugin/SDKImageHelper;->mCropFileUri:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "crop"

    const-string/jumbo v2, "true"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "aspectX"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "aspectY"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "outputX"

    sget v2, Lcom/moba/unityplugin/SDKImageHelper;->mCropSize:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "outputY"

    sget v2, Lcom/moba/unityplugin/SDKImageHelper;->mCropSize:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string/jumbo v1, "return-data"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "outputFormat"

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2}, Landroid/graphics/Bitmap$CompressFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "noFaceDetection"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget-object v1, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    sget-object v3, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    const/4 v4, 0x3

    invoke-virtual {v3, v2, p0, v4}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    sget-object v3, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    sget-object v5, Lcom/moba/unityplugin/SDKImageHelper;->mCropFileUri:Landroid/net/Uri;

    invoke-virtual {v3, v2, v5, v4}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startPhotoZoom, mCropFileUri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/SDKImageHelper;->mCropFileUri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object p0, Lcom/moba/unityplugin/SDKImageHelper;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$4;

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/SDKImageHelper$4;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/moba/unityplugin/SDKImageHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startPhotoZoom, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string/jumbo v0, "startPhotoZoom"

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SDKImgHelper"

    invoke-static {v1, v0, p0}, Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
