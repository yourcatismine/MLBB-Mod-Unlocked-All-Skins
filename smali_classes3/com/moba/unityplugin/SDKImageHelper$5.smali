.class Lcom/moba/unityplugin/SDKImageHelper$5;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKImageHelper;->onGetOriginPhoto()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, "onGetOriginPhoto, path:"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetmSaveDir()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sdk_image_origin_backup.jpg"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetmTempFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/moba/unityplugin/MediaUtil;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetmSaveDir()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "sdk_image_origin.jpg"

    invoke-static {v2, v3}, Lcom/moba/unityplugin/MediaUtil;->createNewFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v6, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v7, 0x1

    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v3, v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-le v8, v5, :cond_0

    int-to-float v1, v5

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v1, v1, v5

    int-to-float v5, v8

    div-float/2addr v1, v5

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetmScale()F

    move-result v5

    mul-float v1, v1, v5

    int-to-float v5, v7

    mul-float v5, v5, v1

    float-to-int v5, v5

    int-to-float v6, v6

    mul-float v6, v6, v1

    float-to-int v1, v6

    invoke-static {v3, v1, v5}, Lcom/moba/unityplugin/MediaUtil;->getBitmapFromPath(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/moba/unityplugin/MediaUtil;->saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;)Z

    goto :goto_0

    :cond_0
    invoke-static {v1, v2}, Lcom/moba/unityplugin/MediaUtil;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "OnGetOriginImage"

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$smsendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/SDKImageHelper;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onGetOriginPhoto, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method
