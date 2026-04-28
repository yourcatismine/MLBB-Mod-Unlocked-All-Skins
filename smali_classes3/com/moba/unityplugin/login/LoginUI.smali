.class public Lcom/moba/unityplugin/login/LoginUI;
.super Landroid/app/Fragment;
.source "LoginUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/moba/unityplugin/IMobaFragment;


# static fields
.field private static DEC_FORMAT:Ljava/text/DecimalFormat; = null

.field private static final TAG:Ljava/lang/String; = "LoginUI"


# instance fields
.field private _dismiss:Z

.field private activity:Landroid/app/Activity;

.field private bgBitmap:Landroid/graphics/Bitmap;

.field private containerView:Landroid/widget/LinearLayout;

.field private contentView:Landroid/widget/FrameLayout;

.field private customerServiceBtn:Landroid/widget/ImageView;

.field private imgBG:Landroid/widget/ImageView;

.field private imgLicense:Landroid/widget/ImageView;

.field private imgProgressSideLeft:Landroid/widget/ImageView;

.field private imgProgressSideRight:Landroid/widget/ImageView;

.field private isNetConnAnimating:Z

.field private llLicense:Landroid/widget/LinearLayout;

.field private llLoadingBottom:Landroid/view/View;

.field private loginUI:Landroid/widget/FrameLayout;

.field private pbLoading:Landroid/widget/ProgressBar;

.field private sh:I

.field private sw:I

.field private tvAccountInfo:Landroid/widget/TextView;

.field private tvConnectState:Landroid/widget/TextView;

.field private tvLicense:Landroid/widget/TextView;

.field private tvProgress:Landroid/widget/TextView;

.field private tvSpeed:Landroid/widget/TextView;

.field private uiVisiable:Z

.field private viewMasking:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginUI;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuiVisiable(Lcom/moba/unityplugin/login/LoginUI;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fput_dismiss(Lcom/moba/unityplugin/login/LoginUI;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/login/LoginUI;->_dismiss:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "#.##"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/moba/unityplugin/login/LoginUI;->DEC_FORMAT:Ljava/text/DecimalFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->isNetConnAnimating:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->_dismiss:Z

    return-void
.end method

.method private static getHumanReadableSize(I)Ljava/lang/String;
    .locals 4

    const/high16 v0, 0x40000000    # 2.0f

    if-lt p0, v0, :cond_0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/moba/unityplugin/login/LoginUI;->DEC_FORMAT:Ljava/text/DecimalFormat;

    int-to-float p0, p0

    const/high16 v2, 0x30800000

    mul-float p0, p0, v2

    float-to-double v2, p0

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "GB"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x100000

    if-lt p0, v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/moba/unityplugin/login/LoginUI;->DEC_FORMAT:Ljava/text/DecimalFormat;

    int-to-float p0, p0

    const/high16 v2, 0x35800000

    mul-float p0, p0, v2

    float-to-double v2, p0

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "MB"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/moba/unityplugin/login/LoginUI;->DEC_FORMAT:Ljava/text/DecimalFormat;

    int-to-float p0, p0

    const/high16 v2, 0x3a800000    # 9.765625E-4f

    mul-float p0, p0, v2

    float-to-double v2, p0

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "KB"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getHumanReadableSize, Exception "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LoginUI"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method private initBackground()V
    .locals 30

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    const-string v2, "moba_loading_bg"

    const-string v3, ""

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v0, "RawImg/android/firstloadingbg.jpg"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_4

    :cond_1
    iget-object v2, v1, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_3
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v6, "LoginUI"

    if-nez v3, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    :cond_5
    :try_start_0
    iget-object v3, v1, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v7, 0x400

    new-array v7, v7, [B

    :goto_1
    invoke-virtual {v0, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_6

    invoke-virtual {v3, v7, v5, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    :cond_6
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "initBackground, firstloadingbg file copy Exception: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "initBackground, firstloadingbg file not found"

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-void

    :cond_9
    :try_start_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v4, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth()I

    move-result v7

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight()I

    move-result v8

    int-to-float v9, v7

    const/high16 v10, 0x3f800000    # 1.0f

    mul-float v11, v9, v10

    int-to-float v12, v8

    div-float/2addr v11, v12

    iget-object v13, v1, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    invoke-static {v13}, Lcom/moba/unityplugin/login/ScreenUtil;->isFoldScreenOrPad(Landroid/app/Activity;)Z

    move-result v13

    const v14, 0x41029cbc

    const/high16 v15, 0x44440000    # 784.0f

    const/high16 v16, 0x44200000    # 640.0f

    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v13, :cond_d

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v9

    if-eqz v9, :cond_a

    const-string v9, "initBackground, pad 1"

    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    int-to-float v9, v3

    mul-float v10, v10, v9

    const v12, 0x448e4000    # 1138.0f

    mul-float v10, v10, v12

    const v12, 0x44ba8000    # 1492.0f

    div-float/2addr v10, v12

    int-to-float v12, v0

    mul-float v16, v16, v12

    div-float v16, v16, v15

    cmpl-float v13, v16, v12

    if-lez v13, :cond_c

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v13

    if-eqz v13, :cond_b

    const-string v13, "initBackground, pad, \u8ba1\u7b97\u7ed3\u679c\u8d85\u51fa\u56fe\u7247\u9ad8\u5ea6\uff0c\u6309\u56fe\u7247\u9ad8\u5ea6\u88c1\u526a\u663e\u793a"

    invoke-static {v6, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    move/from16 v16, v12

    :cond_c
    sub-float v13, v9, v10

    div-float v13, v13, v17

    float-to-int v13, v13

    add-float/2addr v9, v10

    div-float v9, v9, v17

    float-to-int v9, v9

    sub-float v12, v12, v16

    div-float v12, v12, v17

    sub-float/2addr v12, v14

    float-to-int v12, v12

    int-to-float v14, v12

    add-float v14, v14, v16

    float-to-int v14, v14

    const/4 v15, 0x0

    goto/16 :goto_5

    :cond_d
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v13

    if-eqz v13, :cond_e

    const-string v13, "initBackground, pad 0"

    invoke-static {v6, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    int-to-float v13, v0

    mul-float v16, v16, v13

    div-float v16, v16, v15

    sub-float v13, v13, v16

    div-float v13, v13, v17

    sub-float/2addr v13, v14

    float-to-int v13, v13

    int-to-float v14, v13

    add-float v14, v14, v16

    float-to-int v14, v14

    mul-float v9, v9, v16

    mul-float v9, v9, v10

    div-float/2addr v9, v12

    int-to-float v12, v3

    cmpl-float v15, v9, v12

    if-lez v15, :cond_10

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v9

    if-eqz v9, :cond_f

    const-string v9, "initBackground, pad, \u8ba1\u7b97\u7ed3\u679c\u8d85\u51fa\u56fe\u7247\u5bbd\u5ea6\uff0c\u6309\u56fe\u7247\u5bbd\u5ea6\u88c1\u526a\u663e\u793a"

    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    move v9, v12

    :cond_10
    mul-float v15, v9, v10

    div-float v15, v15, v16

    sub-float v18, v11, v15

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5

    move-object/from16 v18, v6

    float-to-double v5, v4

    const-wide v21, 0x3f789374bc6a7efaL    # 0.006

    cmpg-double v4, v5, v21

    if-gez v4, :cond_14

    mul-float v4, v16, v11

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_11

    const-string v5, "initBackground, pad, \u6821\u6b63\u7cbe\u5ea6 0"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object/from16 v6, v18

    :try_start_3
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_11
    move-object/from16 v6, v18

    :goto_3
    mul-float v10, v10, v4

    div-float v10, v10, v16

    cmpl-float v5, v4, v12

    if-lez v5, :cond_13

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v4, "initBackground, pad, \u6821\u6b63\u7cbe\u5ea6 1"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    move v15, v10

    move v10, v12

    goto :goto_4

    :cond_13
    move v15, v10

    move v10, v4

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v4, v1

    move-object/from16 v1, v18

    goto/16 :goto_7

    :cond_14
    move-object/from16 v6, v18

    move v10, v9

    :goto_4
    sub-float v4, v12, v10

    div-float v4, v4, v17

    float-to-int v4, v4

    add-float/2addr v12, v10

    div-float v12, v12, v17

    float-to-int v9, v12

    move v12, v13

    move v13, v4

    :goto_5
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    const/16 v17, 0xa

    const/16 v18, 0x9

    const/16 v21, 0x8

    const/16 v22, 0x7

    const/16 v23, 0x6

    const/16 v24, 0x5

    const/16 v25, 0x4

    const/16 v26, 0x3

    const/16 v27, 0x2

    const-string v5, "initBackground, \u56fe\u7247\u5927\u5c0f: %dx%d, \u56fe\u7247\u4e2d\u5c06\u4f1a\u663e\u793a\u7684\u5927\u5c0f: %fx%f, \u5bbd\u9ad8\u6bd4:%f, \u533a\u57df:left-top-right-bottom:%d-%d-%d-%d, \u5c4f\u5e55\u5927\u5c0f:%dx%d, \u5bbd\u9ad8\u6bd4:%f"

    if-eqz v4, :cond_15

    const/16 v4, 0xc

    :try_start_4
    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v20, 0x0

    aput-object v4, v1, v20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v19, 0x1

    aput-object v4, v1, v19

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v1, v27

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v1, v26

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v1, v25

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v24

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v23

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v22

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v21

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v18

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v17

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/16 v28, 0xb

    aput-object v4, v1, v28

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/lang/String;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v1

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v4, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v4, p0

    move-object/from16 v29, v6

    :try_start_5
    iget-object v6, v4, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_16

    const-string v6, "initBackground"

    invoke-direct {v4, v6}, Lcom/moba/unityplugin/login/LoginUI;->recycleBgBitmap(Ljava/lang/String;)V

    :cond_16
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6, v13, v12, v9, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v6, v2}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v4, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    iget-object v2, v4, Lcom/moba/unityplugin/login/LoginUI;->imgBG:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_17

    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v1, v27

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v1, v26

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v1, v25

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v24

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v23

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v22

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v21

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v18

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v17

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/16 v2, 0xb

    aput-object v0, v1, v2

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 v1, v29

    :try_start_6
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    move-object/from16 v1, v29

    goto :goto_7

    :catch_4
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_6

    :catch_5
    move-exception v0

    move-object v4, v1

    :goto_6
    move-object v1, v6

    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "decode bitmap Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    :goto_8
    return-void
.end method

.method private onLayoutChange()V
    .locals 10

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginUI"

    if-eqz v0, :cond_0

    const-string v0, "onCreateView, onLayoutChange"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    if-nez v2, :cond_2

    return-void

    :cond_2
    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth(Landroid/app/Activity;)I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight()I

    move-result v4

    invoke-static {v3, v2, v4}, Lcom/moba/unityplugin/login/ScreenUtil;->setViewSize(Landroid/view/View;II)V

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->llLoadingBottom:Landroid/view/View;

    if-nez v3, :cond_3

    return-void

    :cond_3
    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight(Landroid/app/Activity;)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3e8f5c29    # 0.28f

    mul-float v0, v0, v3

    float-to-int v0, v0

    const/16 v3, 0x4c

    invoke-static {v3}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    move-result v3

    iget-object v4, p0, Lcom/moba/unityplugin/login/LoginUI;->llLoadingBottom:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->llLoadingBottom:Landroid/view/View;

    invoke-static {v3, v2, v0}, Lcom/moba/unityplugin/login/ScreenUtil;->setViewSize(Landroid/view/View;II)V

    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->viewMasking:Landroid/view/View;

    const/4 v3, -0x1

    invoke-static {v2, v3, v0}, Lcom/moba/unityplugin/login/ScreenUtil;->setViewSize(Landroid/view/View;II)V

    const/16 v0, 0x28

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    move-result v0

    const/16 v2, 0xc

    invoke-static {v2}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v3, v0, v2, v0, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    const/16 v0, 0x20

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    move-result v0

    const/16 v2, 0x18

    invoke-static {v2}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v2

    const/16 v3, 0x46

    invoke-static {v3}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    move-result v3

    const/16 v4, 0x2a

    invoke-static {v4}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v4

    iget-object v6, p0, Lcom/moba/unityplugin/login/LoginUI;->customerServiceBtn:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v2, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v6, v3, v4, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    const/16 v0, 0xa

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    const/16 v0, 0xd

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v0

    int-to-float v2, v0

    const/high16 v3, 0x41500000    # 13.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x42640000    # 57.0f

    mul-float v3, v3, v2

    float-to-int v3, v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v2, v2, v4

    float-to-int v2, v2

    const/4 v4, 0x3

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v6, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x2

    aput-object v7, v6, v9

    const-string v7, "progressSide_h:%d, progressSide_w:%d  pb:%d"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v6, p0, Lcom/moba/unityplugin/login/LoginUI;->imgProgressSideLeft:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v7, p0, Lcom/moba/unityplugin/login/LoginUI;->imgProgressSideRight:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v3, v7, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v0, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/4 v6, 0x4

    invoke-static {v6}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    div-int/lit8 v6, v3, 0x3

    shl-int/2addr v6, v8

    iget-object v7, p0, Lcom/moba/unityplugin/login/LoginUI;->pbLoading:Landroid/widget/ProgressBar;

    invoke-virtual {v7}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    iput v2, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v7, v6, v5, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v9

    const-string v0, "onLayout, progressBGDrawables_v:%d, progressBGDrawables_h:%d, progressBar Height:%d"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x2f

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getHorizontalSize(I)I

    const/4 v0, 0x5

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v0

    const/16 v2, 0x1e

    invoke-static {v2}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->llLicense:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5, v5, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->imgLicense:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3, v5, v5, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->imgLicense:Landroid/widget/ImageView;

    invoke-static {v3, v2, v2}, Lcom/moba/unityplugin/login/ScreenUtil;->setViewSize(Landroid/view/View;II)V

    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->imgLicense:Landroid/widget/ImageView;

    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "---  adapt ui"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->initBackground()V

    return-void
.end method

.method private performCustomerServiceClick()V
    .locals 4

    const-string v0, "LoginUI"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "performCustomerServiceClick "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->customerServiceClick()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "performCustomerServiceClick, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private performPrivacyclick()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    const-string v1, "0"

    const-string v2, "moba_login_privacy_click"

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "performPrivacyclick, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private recycleBgBitmap(Ljava/lang/String;)V
    .locals 4

    const-string v0, "LoginUI"

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "recycleBgBitmap, recycle background bitmap Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "recycleBgBitmap from: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private reloadData()V
    .locals 0

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->showAccountInfo()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->showPrivacyAgreement()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->onLoading()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->showCustomerService()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->showNetConnectState()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->showProgressBar()V

    return-void
.end method

.method private removePlaceHolderFrom(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "1$"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const-string v0, "2$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const-string v0, "3$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public isUIVisiable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/moba/unityplugin/R$id;->customerService:I

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->performCustomerServiceClick()V

    goto :goto_0

    :cond_0
    sget v0, Lcom/moba/unityplugin/R$id;->imgLicense:I

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->performPrivacyclick()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->onLayoutChange()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth(Landroid/app/Activity;)I

    move-result v0

    iget v1, p0, Lcom/moba/unityplugin/login/LoginUI;->sw:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget v3, p0, Lcom/moba/unityplugin/login/LoginUI;->sh:I

    if-nez v1, :cond_2

    invoke-static {p1}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight(Landroid/app/Activity;)I

    move-result v3

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-nez v2, :cond_3

    return-void

    :cond_3
    iput v0, p0, Lcom/moba/unityplugin/login/LoginUI;->sw:I

    iput v3, p0, Lcom/moba/unityplugin/login/LoginUI;->sh:I

    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->onLayoutChange()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    :try_start_0
    sget-object p1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUILoadingStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kJavaUI:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCreate, ReportMiniStep, Exception:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LoginUI"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->onLayoutChange()V

    sget p3, Lcom/moba/unityplugin/R$layout;->moba_login_container:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->containerView:Landroid/widget/LinearLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->loginUI:I

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->imgBG:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->imgBG:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->tvAccountInfo:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->tvLoadingInfo:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->llLoadingBottom:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->llLoadingBottom:Landroid/view/View;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->tvProgress:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvProgress:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->tvSpeed:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvSpeed:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->pbLoading:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->pbLoading:Landroid/widget/ProgressBar;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->llLicense:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->llLicense:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->imgLicense:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->imgLicense:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->tvLicense:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvLicense:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->imgLicense:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->customerService:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->customerServiceBtn:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->viewMasking:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->viewMasking:Landroid/view/View;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->imgProgressSideLeft:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->imgProgressSideLeft:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget p2, Lcom/moba/unityplugin/R$id;->imgProgressSideRight:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->imgProgressSideRight:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->onLayoutChange()V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI;->containerView:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method public onDestroy()V
    .locals 3

    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->bgBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const-string v0, "onDestroy"

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/login/LoginUI;->recycleBgBitmap(Ljava/lang/String;)V

    :cond_0
    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUILoadingEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kJavaUI:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy, ReportMiniStep, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onFinish()V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/moba/unityplugin/login/LoginUI;->_dismiss:Z

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    sget v2, Lcom/moba/unityplugin/R$anim;->fade_out:I

    invoke-static {v0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v1, Lcom/moba/unityplugin/login/LoginUI$4;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/login/LoginUI$4;-><init>(Lcom/moba/unityplugin/login/LoginUI;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->containerView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onFinish, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public onLoading()V
    .locals 9

    const-string v0, ""

    iget-boolean v1, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    const-string v2, "LoginUI"

    if-nez v1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "onLoading"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v1

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProgress()I

    move-result v3

    iget-object v4, p0, Lcom/moba/unityplugin/login/LoginUI;->pbLoading:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v4, p0, Lcom/moba/unityplugin/login/LoginUI;->tvProgress:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getDownload_size()I

    move-result v3

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getDownload_total_size()I

    move-result v4

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getDownload_speed()I

    move-result v5

    invoke-static {v3}, Lcom/moba/unityplugin/login/LoginUI;->getHumanReadableSize(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/moba/unityplugin/login/LoginUI;->getHumanReadableSize(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Lcom/moba/unityplugin/login/LoginUI;->getHumanReadableSize(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getDownload_fulltxt()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvSpeed:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    invoke-direct {p0, v1}, Lcom/moba/unityplugin/login/LoginUI;->removePlaceHolderFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v1, v6

    const/4 v6, 0x1

    aput-object v4, v1, v6

    const/4 v4, 0x2

    aput-object v5, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/16 v6, 0x21

    const v7, -0xff0100

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_3

    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v8, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v4

    invoke-virtual {v1, v8, v4, v3, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v3

    sub-int/2addr v0, v3

    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v4, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v4, v3, v0, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvSpeed:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onLoading, Exception "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_0
    return-void
.end method

.method public onPause()V
    .locals 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->containerView:Landroid/widget/LinearLayout;

    const-string v1, "LoginUI"

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPause, cancel Animation Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->containerView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->clearAnimation()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPause, clear Animation Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "LoginUI, onPause"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public onResume()V
    .locals 4

    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->_dismiss:Z

    const-string v1, "LoginUI"

    if-eqz v0, :cond_2

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginUI, onResume, dismiss.."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "LoginUI, onResume, dismiss Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "LoginUI, onResume"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-direct {p0}, Lcom/moba/unityplugin/login/LoginUI;->reloadData()V

    return-void
.end method

.method public setDismiss()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->_dismiss:Z

    return-void
.end method

.method public showAccountInfo()V
    .locals 9

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    const-string v1, "LoginUI"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showAccountInfo, UI invisiable"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getAccount_fulltxt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getAccount_version()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getAccount_roleid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isAccount_version_update()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, ""

    const/4 v6, 0x4

    if-eqz v0, :cond_2

    :try_start_1
    iget-object v7, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_3
    invoke-direct {p0, v2}, Lcom/moba/unityplugin/login/LoginUI;->removePlaceHolderFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v5, v7

    const/4 v8, 0x1

    aput-object v4, v5, v8

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_5
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v6

    if-gez v2, :cond_6

    goto :goto_0

    :cond_6
    move v7, v2

    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v7

    add-int/2addr v2, v6

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    const v4, -0xff0100

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v4, 0x21

    invoke-virtual {v0, v3, v7, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_7
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->tvAccountInfo:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showAccountInfo, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_1
    return-void
.end method

.method public showCustomerService()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isShowCustomerService()Z

    move-result v0

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->customerServiceBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public showLoading(Landroid/app/Activity;)V
    .locals 2

    invoke-virtual {p1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    const-string v0, "LoginUI"

    invoke-virtual {p1, v0}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "showLoading, LoginUI is visible"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p1

    const v1, 0x1020002

    invoke-virtual {p1, v1, p0, v0}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public showNetConnectState()V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginUI"

    const-string/jumbo v1, "showNetConnectState, UI invisiable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isAccount_version_update()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getNetConnectState()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getNetConnectStateContent()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    move-object v1, v0

    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->isNetConnAnimating:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    new-array v1, v2, [F

    fill-array-data v1, :array_0

    const-string v3, "alpha"

    invoke-static {v0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    invoke-static {v1, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/moba/unityplugin/login/LoginUI;->isNetConnAnimating:Z

    new-instance v2, Lcom/moba/unityplugin/login/LoginUI$1;

    invoke-direct {v2, p0, v1}, Lcom/moba/unityplugin/login/LoginUI$1;-><init>(Lcom/moba/unityplugin/login/LoginUI;Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v2, Lcom/moba/unityplugin/login/LoginUI$2;

    invoke-direct {v2, p0, v0}, Lcom/moba/unityplugin/login/LoginUI$2;-><init>(Lcom/moba/unityplugin/login/LoginUI;Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data
.end method

.method public showPrivacyAgreement()V
    .locals 9

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    const-string v1, "LoginUI"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showPrivacyAgreement, ui invisiable"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getPrivacy_light_txt_start_index()I

    move-result v2

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->getPrivacy_label()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, ""

    if-eqz v4, :cond_2

    :try_start_1
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvLicense:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-ge v4, v7, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvLicense:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string/jumbo v0, "showPrivacyAgreement, txt error. %s"

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v3, v2, v8

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v2, v4, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_5

    const-string/jumbo v4, "showPrivacyAgreement, startIndex error. index:%d\ttxt:%s"

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v8

    aput-object v3, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    div-int/2addr v2, v7

    :cond_6
    new-instance v4, Landroid/text/SpannableStringBuilder;

    invoke-direct {v4, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    if-lez v2, :cond_7

    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const/4 v6, -0x1

    invoke-direct {v5, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v4, v5, v8, v2, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    move v8, v2

    :cond_7
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    const-string v5, "#5bebf0"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v3, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v5, 0x21

    invoke-virtual {v4, v3, v8, v2, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v3, Lcom/moba/unityplugin/login/LoginUI$3;

    invoke-direct {v3, p0, v0}, Lcom/moba/unityplugin/login/LoginUI$3;-><init>(Lcom/moba/unityplugin/login/LoginUI;Lcom/moba/unityplugin/login/LogicDataProvider;)V

    invoke-virtual {v4, v3, v8, v2, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvLicense:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->tvLicense:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showPrivacyAgreement, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_0
    return-void
.end method

.method public showProgressBar()V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LoginUI;->uiVisiable:Z

    const-string v1, "LoginUI"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showProgressBar, ui invisiable"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isShowProgressBar()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->loginUI:Landroid/widget/FrameLayout;

    sget v3, Lcom/moba/unityplugin/R$id;->flProgressBar:I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    if-nez v2, :cond_3

    return-void

    :cond_3
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->tvConnectState:Landroid/widget/TextView;

    if-eqz v2, :cond_4

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_4
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->tvSpeed:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_5
    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->tvProgress:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showProgressBar, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_1
    return-void
.end method

.method public startGame(Landroid/view/View;)V
    .locals 7

    const-string v0, "LoginUI"

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    if-ge v3, v1, :cond_2

    iget-object v5, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v5

    sget v6, Lcom/moba/unityplugin/R$id;->loginUI:I

    if-ne v5, v6, :cond_1

    iget-object v2, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startGame index:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " next layer viewId: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "startGame add view index error, "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    const/4 v2, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    if-nez v2, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginUI;->contentView:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    return-void
.end method
