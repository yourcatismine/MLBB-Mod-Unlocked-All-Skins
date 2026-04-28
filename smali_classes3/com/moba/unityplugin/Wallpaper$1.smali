.class Lcom/moba/unityplugin/Wallpaper$1;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Wallpaper;->createLiveWallpaper(Landroid/content/Context;Ljava/lang/String;Lcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/Wallpaper;

.field private final synthetic val$cacheIdentifier:Ljava/lang/String;

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$fileNamePrefix:Ljava/lang/String;

.field private final synthetic val$fileType:Ljava/lang/String;

.field private final synthetic val$folderPath:Ljava/lang/String;

.field private final synthetic val$fps:I

.field private final synthetic val$frameCount:I

.field private final synthetic val$height:I

.field private final synthetic val$threadCount:I

.field private final synthetic val$useCache:Z

.field private final synthetic val$videoFolder:Ljava/lang/String;

.field private final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Wallpaper;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;IIIIZLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    iput p2, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$frameCount:I

    iput-object p3, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$fileNamePrefix:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$fileType:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$folderPath:Ljava/lang/String;

    iput-object p6, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$context:Landroid/content/Context;

    iput-object p7, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$cacheIdentifier:Ljava/lang/String;

    iput p8, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$width:I

    iput p9, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$height:I

    iput p10, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$fps:I

    iput p11, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$threadCount:I

    iput-boolean p12, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$useCache:Z

    iput-object p13, p0, Lcom/moba/unityplugin/Wallpaper$1;->val$videoFolder:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 22

    move-object/from16 v12, p0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$frameCount:I

    div-int/lit8 v1, v1, 0x5

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    iget v3, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$frameCount:I

    if-lt v2, v3, :cond_0

    iget-object v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    iget-object v2, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$context:Landroid/content/Context;

    iget-object v3, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$cacheIdentifier:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperVideoCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v14

    iget-object v15, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    iget-object v11, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$context:Landroid/content/Context;

    iget v10, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$width:I

    iget v9, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$height:I

    iget v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$fps:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v16

    iget v7, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$threadCount:I

    new-instance v6, Lcom/moba/unityplugin/Wallpaper$1$1;

    invoke-direct {v6, v12}, Lcom/moba/unityplugin/Wallpaper$1$1;-><init>(Lcom/moba/unityplugin/Wallpaper$1;)V

    new-instance v17, Lcom/moba/unityplugin/Wallpaper$1$2;

    iget-object v3, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$context:Landroid/content/Context;

    iget-boolean v4, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$useCache:Z

    iget-object v5, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$videoFolder:Ljava/lang/String;

    iget-object v2, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$cacheIdentifier:Ljava/lang/String;

    iget-object v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$fileNamePrefix:Ljava/lang/String;

    iget-object v13, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$fileType:Ljava/lang/String;

    move-object/from16 v18, v1

    move-object/from16 v1, v17

    move-object/from16 v19, v2

    move-object/from16 v2, p0

    move-object/from16 v20, v6

    move-object v6, v14

    move/from16 v21, v7

    move-object/from16 v7, v19

    move/from16 v19, v9

    move-object/from16 v9, v18

    move/from16 v18, v10

    move-object v10, v13

    move-object v13, v11

    move-object v11, v0

    invoke-direct/range {v1 .. v11}, Lcom/moba/unityplugin/Wallpaper$1$2;-><init>(Lcom/moba/unityplugin/Wallpaper$1;Landroid/content/Context;ZLjava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    move-object v1, v15

    move-object v2, v13

    move-object v3, v0

    move-object v4, v14

    move/from16 v5, v18

    move/from16 v6, v19

    move/from16 v7, v16

    move/from16 v8, v21

    move-object/from16 v9, v20

    move-object/from16 v10, v17

    invoke-static/range {v1 .. v10}, Lcom/moba/unityplugin/Wallpaper;->access$3(Lcom/moba/unityplugin/Wallpaper;Landroid/content/Context;Ljava/util/List;Ljava/io/File;IIIILcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    const-string v1, "can not create video from images"

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/Wallpaper;->access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->gc()V

    goto/16 :goto_1

    :cond_0
    const-string v3, "%s%05d.%s"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$fileNamePrefix:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    add-int/lit8 v5, v2, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v4, v7

    iget-object v6, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$fileType:Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v6, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    iget-object v6, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$folderPath:Ljava/lang/String;

    invoke-direct {v4, v6, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v3}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v3

    if-eqz v3, :cond_1

    rem-int/2addr v2, v1

    if-nez v2, :cond_1

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    int-to-float v2, v5

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v2, v2, v3

    iget v4, v12, Lcom/moba/unityplugin/Wallpaper$1;->val$frameCount:I

    int-to-float v4, v4

    mul-float v4, v4, v3

    div-float/2addr v2, v4

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v2, v2, v3

    iget-object v3, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Wallpaper;->access$1(Lcom/moba/unityplugin/Wallpaper;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, v5

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v1}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createLiveWallpaper, read files Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Wallpaper"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v1, v12, Lcom/moba/unityplugin/Wallpaper$1;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_3
    :goto_1
    return-void
.end method
