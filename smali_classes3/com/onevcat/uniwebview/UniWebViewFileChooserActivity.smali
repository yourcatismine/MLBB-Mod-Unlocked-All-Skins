.class public Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;
.super Landroid/app/Activity;
.source "UniWebViewFileChooserActivity.java"


# static fields
.field static final CHROME_CLIENT_BINDER_KEY:Ljava/lang/String; = "chromeClient"

.field private static final FILECHOOSER_RESULTCODE:I = 0x1258e43

.field private static final WRITE_EXTERNAL_STORAGE_REQUEST_CODE:I = 0x1258e44

.field static mainActivity:Landroid/app/Activity;


# instance fields
.field private chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;


# direct methods
.method static bridge synthetic -$$Nest$fgetchromeClient(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;)Lcom/onevcat/uniwebview/UniWebViewChromeClient;
    .locals 0

    iget-object p0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private startFileChooserActivity()V
    .locals 12

    const-string v0, "file:"

    const-string v1, "Error while creating image file. Throwable: "

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v4, 0x15

    const-string v5, ""

    const/4 v6, 0x1

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    :try_start_1
    iget-object v7, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v7}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->createImageFile()Ljava/io/File;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    const-string v9, "PhotoPath"

    invoke-virtual {v2, v9, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v9

    goto :goto_1

    :catchall_1
    move-exception v9

    goto :goto_0

    :catchall_2
    move-exception v9

    move-object v7, v3

    :goto_0
    move-object v8, v5

    :goto_1
    :try_start_4
    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_2
    if-eqz v7, :cond_1

    invoke-static {p0, v7}, Lcom/moba/unityplugin/AndroidUtile;->GetFileUri(Landroid/app/Activity;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->setCameraPhotoPath(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v0, v7}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->setCameraFile(Ljava/io/File;)V

    const-string v0, "output"

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v4, :cond_0

    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v2, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_0
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/high16 v3, 0x10000

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const/4 v7, 0x3

    invoke-virtual {p0, v3, v1, v7}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_3

    :cond_1
    move-object v2, v3

    :cond_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v1}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->getFileChooserParams()Landroid/webkit/WebChromeClient$FileChooserParams;

    move-result-object v1

    const-string v3, "*/*"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v7, 0x0

    if-lt v3, v4, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    array-length v4, v3

    if-lt v4, v6, :cond_3

    aget-object v3, v3, v7

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v1}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_3
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz v2, :cond_4

    new-array v1, v6, [Landroid/content/Intent;

    aput-object v2, v1, v7

    goto :goto_4

    :cond_4
    new-array v1, v7, [Landroid/content/Intent;

    :goto_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.CHOOSER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.extra.TITLE"

    const-string v4, "Image Chooser"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.INTENT"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.INITIAL_INTENTS"

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    const v0, 0x1258e43

    invoke-virtual {p0, v2, v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    return-void
.end method


# virtual methods
.method CheckPermissions()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity$1;-><init>(Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;IILandroid/content/Intent;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "chromeClient"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    check-cast p1, Lcom/onevcat/uniwebview/ObjectWrapperForBinder;

    invoke-virtual {p1}, Lcom/onevcat/uniwebview/ObjectWrapperForBinder;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->CheckPermissions()Z

    move-result p1

    if-nez p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_1

    const-string p1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v0, "android.permission.CAMERA"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    const v0, 0x1258e44

    invoke-virtual {p0, p1, v0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->startFileChooserActivity()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const p2, 0x1258e44

    if-ne p1, p2, :cond_2

    const/4 p1, 0x0

    aget p2, p3, p1

    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->startFileChooserActivity()V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->receivedFileValue(Landroid/content/Intent;Z)V

    :cond_1
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewFileChooserActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method
