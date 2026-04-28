.class Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 23

    move-object/from16 v1, p0

    const-string v0, " ms"

    const-string v2, "id: "

    const-string v3, "Wallpaper-VideoGenerateThread"

    :try_start_0
    new-instance v5, Ljava/io/File;

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$0(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    :try_start_1
    iget-object v7, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v7}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    goto :goto_0

    :cond_0
    const-wide/16 v10, 0x0

    :goto_0
    new-instance v7, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;

    iget-object v12, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v12}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$2(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v12

    invoke-direct {v7, v5, v12}, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;-><init>(Ljava/io/File;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    iget-object v12, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v12}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$3(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v13, 0x0

    :goto_1
    if-lt v13, v12, :cond_1

    const-string v0, "Unkhown Error"

    goto/16 :goto_4

    :cond_1
    :try_start_3
    iget-object v14, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v14}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$3(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_a

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v15, :cond_2

    goto/16 :goto_5

    :cond_2
    :try_start_4
    iget-object v15, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v15}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    goto :goto_2

    :cond_3
    const-wide/16 v15, 0x0

    :goto_2
    iget-object v4, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$4(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v4

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$5(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v6

    invoke-static {v14, v4, v6}, Lcom/moba/unityplugin/images2mp4/BitmapUtil;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v4

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$6(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v6, v14, v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$7(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v18, v18, v15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    move-wide/from16 v8, v18

    goto :goto_3

    :cond_4
    const-wide/16 v8, 0x0

    const-wide/16 v14, 0x0

    :goto_3
    invoke-virtual {v7, v4}, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->encodeImage(Landroid/graphics/Bitmap;)V

    iget-object v4, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    sub-long v14, v20, v14

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", run, frame: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v13, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", decode bitmap time: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", encode image time: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    rem-int/lit8 v4, v13, 0x5

    if-nez v4, :cond_6

    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_6
    add-int/lit8 v4, v13, 0x1

    int-to-float v4, v4

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v4, v4, v6

    int-to-float v8, v12

    mul-float v8, v8, v6

    div-float/2addr v4, v8

    :try_start_5
    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6, v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$9(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;F)V

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    iget-object v4, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", run, decode bitmap or encode image Throwable: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    invoke-virtual {v7}, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->finish()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v5}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const/4 v7, 0x0

    :goto_4
    if-eqz v7, :cond_9

    :try_start_7
    invoke-virtual {v7}, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->finish()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    iget-object v0, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v0}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", run, total time: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " s"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :cond_8
    const/4 v4, 0x1

    :try_start_9
    const-string v0, ""
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-object v4, v0

    const/4 v6, 0x0

    const/16 v17, 0x1

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_6

    :cond_9
    move-object v4, v0

    move-object v6, v7

    const/16 v17, 0x0

    goto :goto_8

    :cond_a
    :goto_5
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_1

    :catchall_2
    move-exception v0

    move-object v6, v7

    const/4 v4, 0x0

    goto :goto_7

    :catchall_3
    move-exception v0

    const/4 v4, 0x0

    :goto_6
    const/4 v6, 0x0

    :goto_7
    :try_start_a
    iget-object v7, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v7}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v7

    if-eqz v7, :cond_b

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v8}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", run, Throwable: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    invoke-static {v5}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    move/from16 v17, v4

    move-object v4, v0

    :goto_8
    if-eqz v6, :cond_c

    :try_start_b
    invoke-virtual {v6}, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->finish()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object v5, v0

    :try_start_c
    iget-object v0, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v0}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v6}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", run, sequenceEncoder finish Throwable: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    move/from16 v4, v17

    goto :goto_a

    :cond_c
    :goto_9
    move/from16 v0, v17

    goto :goto_b

    :catchall_6
    move-exception v0

    goto :goto_a

    :catchall_7
    move-exception v0

    const/4 v4, 0x0

    :goto_a
    iget-object v5, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v5}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z

    move-result v5

    if-eqz v5, :cond_d

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", run, working thread run Throwable: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    move/from16 v22, v4

    move-object v4, v0

    move/from16 v0, v22

    :goto_b
    iget-object v2, v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;->this$1:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-static {v2, v0, v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->access$10(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;ZLjava/lang/String;)V

    return-void
.end method
