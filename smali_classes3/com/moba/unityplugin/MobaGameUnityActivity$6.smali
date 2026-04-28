.class Lcom/moba/unityplugin/MobaGameUnityActivity$6;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->checkAllExtractFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$checkOverrideUUID:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->val$checkOverrideUUID:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 26

    move-object/from16 v1, p0

    const-string v2, "1"

    const-string v3, "2"

    const-string v4, "body"

    const-string/jumbo v5, "string"

    const-string/jumbo v6, "title"

    const-string v7, ""

    const-string v8, "MobaGameUnityActivity"

    const-string v9, "Extract Stop. Total time: "

    const-string v10, "checkAllExtractFinished, write onceflag Throwable: "

    const-string v0, "Extract Stop, write _extractor_: "

    const-string v11, "checkAllExtractFinished, write extrator Throwable: "

    :try_start_0
    iget-object v13, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v13}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v13

    const-string/jumbo v14, "version/android/realversion.xml"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v12}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmPersistentAssetsDataPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v12, "version/android"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v15, "realversion.xml"

    invoke-static {v13, v14, v12, v15}, Lcom/moba/unityplugin/Utils;->CopyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    iget-object v12, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v13, "checkAllExtractFinished, Utils.CopyAsset realversion.xml failed"

    const/4 v14, 0x1

    invoke-static {v12, v13, v7, v14}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mshowNoSpaceError(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    :try_start_1
    new-instance v13, Ljava/io/File;

    iget-object v14, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v14}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_1

    invoke-virtual {v13}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_1
    :try_start_3
    invoke-virtual {v13}, Ljava/io/File;->createNewFile()Z

    new-instance v14, Ljava/io/FileOutputStream;

    const/4 v15, 0x1

    invoke-direct {v14, v13, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v14, v15}, Ljava/io/FileOutputStream;->write(I)V

    invoke-virtual {v14}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v13

    if-eqz v13, :cond_2

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v11, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v12, 0x1

    invoke-static {v11, v0, v7, v12}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mshowNoSpaceError(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/4 v12, 0x1

    :cond_2
    :goto_1
    const-string v0, "__Extracted_Result__"

    if-eqz v12, :cond_4

    :try_start_5
    new-instance v9, Ljava/io/File;

    iget-object v10, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v10}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    :cond_3
    :try_start_6
    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v10, 0x1

    invoke-static {v9, v0, v3, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_4
    iget-object v11, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v12, "__Extracted_PersistentFilesPath__"

    invoke-static {v11}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmPersistentFilesPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x1

    invoke-static {v11, v12, v13, v14}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v11, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v12, "0"

    invoke-static {v11, v0, v12, v14}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :try_start_7
    new-instance v0, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v12}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmPersistentAssetsDataPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/onceflag.dat"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    new-instance v11, Ljava/io/FileOutputStream;

    const/4 v12, 0x1

    invoke-direct {v11, v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v11, v12}, Ljava/io/FileOutputStream;->write(I)V

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_2
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static {v0, v10, v11}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmEndExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;J)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    invoke-static {v0, v10, v11}, Lcom/moba/unityplugin/Utile;->SetUnzipTimestamp(Landroid/app/Activity;J)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v0

    const/16 v10, 0x1c

    if-gt v0, v10, :cond_6

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->GetTotalPSS(Landroid/app/Activity;)I

    move-result v10

    invoke-static {v0, v10}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmEndExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    :cond_6
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmEndExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;)J

    move-result-wide v10

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmBeginExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;)J

    move-result-wide v12

    sub-long/2addr v10, v12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " MS, extractBeginPss: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmBeginExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " MB, extractEndPss: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmEndExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " MB, threadCount: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v9, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", checkOverrideUUID: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->val$checkOverrideUUID:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v16

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v18, "Extract Stop"

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v21

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmBeginExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v22

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmEndExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v23

    sget v24, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmZ7Version(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v17, v0

    move-wide/from16 v19, v10

    invoke-virtual/range {v16 .. v25}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/16 v9, 0x64

    invoke-static {v0, v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "checkAllExtractFinished, 2 Throwable: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v10, 0x1

    invoke-static {v9, v0, v7, v10}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mshowNoSpaceError(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_3
    :try_start_9
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/moba/unityplugin/Utile;->isAppInForeground(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "checkAllExtractFinished, create background push notification"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v9, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v10

    iget-object v11, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v10, v11}, Lcom/moba/unityplugin/PushNotification;->init(Landroid/content/Context;)V

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    const-string v11, "name"

    const-string v12, "99"

    invoke-virtual {v10, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    :try_start_a
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "app_name"

    invoke-virtual {v11, v12, v5, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_4

    :catchall_5
    :try_start_b
    const-string v11, "Mobile Legends: Bang Bang"

    invoke-virtual {v10, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :goto_4
    :try_start_c
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string/jumbo v11, "resource_unpack_finished_push"

    invoke-virtual {v6, v11, v5, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_5

    :catchall_6
    :try_start_d
    const-string v0, "Resources extract completed. Log in the game now!>>>"

    invoke-virtual {v10, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    const-string v0, "delay"

    invoke-virtual {v10, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "repeat"

    const-string v4, "false"

    invoke-virtual {v10, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "priority"

    invoke-virtual {v10, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "sound"

    invoke-virtual {v10, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "badge"

    invoke-virtual {v10, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v10}, Lcom/moba/unityplugin/PushNotifacationManager;->AddPush(Ljava/util/HashMap;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkAllExtractFinished, create background push notification Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_7
    :goto_6
    return-void
.end method
