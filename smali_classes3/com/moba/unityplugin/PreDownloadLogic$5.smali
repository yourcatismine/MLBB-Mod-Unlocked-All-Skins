.class Lcom/moba/unityplugin/PreDownloadLogic$5;
.super Ljava/lang/Object;
.source "PreDownloadLogic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PreDownloadLogic;->doCopyAssets()V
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
    .locals 20

    const-string v1, ", TO: "

    const-string v2, ""

    const-string v3, "[DEBUG]"

    const-string v4, "1"

    const-string v0, "doCopyAssets, files null or empty in overrideAssetsPath: "

    const-string v5, "doCopyAssets, PatchFileList_SDK.xml null or empty in overrideAssetsPath: "

    const-string v6, "doCopyAssets, BinaryPatchMD5.xml null or empty in overrideAssetsPath: "

    const-string v7, "doCopyAssets, overrideAssetsPath: "

    const/4 v8, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v7, Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v11

    const-string v12, "Document/android/BinaryPatchMD5.xml"

    invoke-direct {v7, v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x1

    invoke-static {v7, v11}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreadXMLMD5(Ljava/io/File;Z)Ljava/util/HashMap;

    move-result-object v19

    if-eqz v19, :cond_1

    invoke-virtual/range {v19 .. v19}, Ljava/util/HashMap;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_2

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v12

    if-eqz v12, :cond_2

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v6, Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v7

    const-string v12, "PatchFileList_SDK.xml"

    invoke-direct {v6, v7, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6, v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreadXMLMD5(Ljava/io/File;Z)Ljava/util/HashMap;

    move-result-object v7

    if-eqz v7, :cond_1a

    invoke-virtual {v7}, Ljava/util/HashMap;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_3

    goto/16 :goto_7

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smgetAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_19

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-gtz v6, :cond_4

    goto/16 :goto_6

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v6, "__SDKOverrideVerify1__"

    invoke-static {v0, v6, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v6, 0x4000

    if-eqz v0, :cond_6

    invoke-virtual {v0, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-array v0, v6, [B

    const/4 v12, 0x1

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v13

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v15

    move-object v14, v5

    move-object/from16 v16, v19

    move-object/from16 v17, v7

    move-object/from16 v18, v0

    invoke-static/range {v12 .. v18}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smverifyMD5OrExists(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;[B)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_7

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v0, v12}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :cond_6
    const/4 v0, 0x0

    :cond_7
    :goto_0
    move-object v12, v0

    const/4 v0, 0x0

    :goto_1
    :try_start_1
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v13

    if-ge v0, v13, :cond_d

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/io/File;

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v15, v11, v14}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v13, v15}, Lcom/moba/unityplugin/Utile;->moveFile(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_9

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_8

    goto :goto_2

    :cond_8
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v0, v11}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :cond_9
    :goto_2
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v11

    if-nez v11, :cond_a

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v11

    if-eqz v11, :cond_c

    :cond_a
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "doCopyAssets, "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v0, 0x1

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "/"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", FROM: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v13, v11}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_c
    add-int/lit8 v0, v0, 0x1

    const/4 v11, 0x1

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "doCopyAssets, copyFile, Throwable: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v11, "__SDKOverrideVerify2__"

    invoke-static {v0, v11, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    if-nez v12, :cond_e

    new-array v0, v6, [B

    move-object/from16 v18, v0

    goto :goto_3

    :cond_e
    move-object/from16 v18, v12

    :goto_3
    const/4 v12, 0x2

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v13

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v15

    move-object v14, v5

    move-object/from16 v16, v19

    move-object/from16 v17, v7

    invoke-static/range {v12 .. v18}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smverifyMD5OrExists(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;[B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_4

    :cond_f
    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :cond_10
    :goto_4
    :try_start_4
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "version/android/realversion_u5.xml"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_15

    new-instance v4, Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "version/android/realversion.xml"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v4}, Lcom/moba/unityplugin/Utile;->moveFile(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_12

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_11

    goto :goto_5

    :cond_11
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v0, v5}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :cond_12
    :goto_5
    :try_start_5
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v5

    if-nez v5, :cond_13

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v5

    if-eqz v5, :cond_15

    :cond_13
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doCopyAssets, rename realversion_u5.xml, FROM: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v9

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "__SDKOverrideTime"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "__"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x1

    invoke-static {v4, v5, v2, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v2

    if-nez v2, :cond_16

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v2

    if-eqz v2, :cond_18

    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "doCopyAssets: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", elapsedTime: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " milliseconds"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmReportDetails()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckSucceeded()V

    goto :goto_8

    :cond_19
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathFilesEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :cond_1a
    :goto_7
    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathPatchListMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :catchall_1
    move-exception v0

    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doCopyAssets, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :goto_8
    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    return-void

    :catchall_2
    move-exception v0

    invoke-static {v8}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmIsCopyingAssets(Z)V

    goto :goto_a

    :goto_9
    throw v0

    :goto_a
    goto :goto_9
.end method
