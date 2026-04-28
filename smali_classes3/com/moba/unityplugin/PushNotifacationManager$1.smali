.class Lcom/moba/unityplugin/PushNotifacationManager$1;
.super Ljava/lang/Object;
.source "PushNotifacationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PushNotifacationManager;->getImageFromURL(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field shareBitmap:Landroid/graphics/Bitmap;

.field final synthetic val$imageResult:Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;

.field final synthetic val$pic_addr:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$pic_addr:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$imageResult:Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "PushNotifacationManager"

    const-string v1, "ERROR GetImageFromUrl:url="

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$pic_addr:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v2, "GET"

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v2, 0x1388

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v4, 0xc8

    if-ne v2, v4, :cond_0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->shareBitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$pic_addr:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "|responseCode="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$imageResult:Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;

    if-eqz v0, :cond_5

    goto :goto_2

    :catch_0
    move-exception v2

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v3

    move-object v5, v3

    move-object v3, v2

    move-object v2, v5

    :goto_1
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$pic_addr:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$imageResult:Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;

    if-eqz v0, :cond_5

    :goto_2
    iget-object v1, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->shareBitmap:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;->OnImageResult(Landroid/graphics/Bitmap;)V

    :cond_5
    return-void

    :catchall_1
    move-exception v0

    move-object v2, v3

    :goto_3
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    iget-object v1, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->val$imageResult:Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;

    if-eqz v1, :cond_7

    iget-object v2, p0, Lcom/moba/unityplugin/PushNotifacationManager$1;->shareBitmap:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2}, Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;->OnImageResult(Landroid/graphics/Bitmap;)V

    :cond_7
    throw v0
.end method
