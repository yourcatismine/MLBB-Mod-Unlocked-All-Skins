.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;
.super Ljava/lang/Object;
.source "PLShortVideoComposer.java"


# instance fields
.field private mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-direct {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/k;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    return-void
.end method


# virtual methods
.method public cancelComposeImages()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a()V

    return-void
.end method

.method public cancelComposeItems()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k;->b()V

    return-void
.end method

.method public cancelComposeToGIF()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k;->c()V

    return-void
.end method

.method public cancelComposeVideos()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k;->d()V

    return-void
.end method

.method public composeImages(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_image:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "operation_compose_image"

    invoke-virtual {v1, v2, v4, v3}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v10, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    move-object v9, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    invoke-virtual/range {v5 .. v12}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    return v1
.end method

.method public composeImages(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_image:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "operation_compose_image"

    invoke-virtual {v1, v2, v4, v3}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object v6, p1

    move-object v7, p2

    move/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    invoke-virtual/range {v5 .. v12}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    return v1
.end method

.method public composeImages(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_image:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "operation_compose_image"

    invoke-virtual {v1, v2, v4, v3}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v10, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v6, p1

    move-object v7, p2

    move/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    invoke-virtual/range {v5 .. v12}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    return v1
.end method

.method public composeItems(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    sget-object v7, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v8, p4

    invoke-virtual/range {v0 .. v8}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->composeItems(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public composeItems(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Ljava/lang/String;",
            "FF",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_item:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "operation_compose_item"

    invoke-virtual {v1, v2, v4, v3}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move-object/from16 v12, p7

    move-object/from16 v13, p8

    invoke-virtual/range {v5 .. v13}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    return v1
.end method

.method public composeItems(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Ljava/lang/String;",
            "FF",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    sget-object v7, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->composeItems(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    return v0
.end method

.method public composeToGIF(Ljava/util/List;IZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;IZ",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_gif:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "operation_compose_gif"

    invoke-virtual {v0, v1, v3, v2}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object v5, p1

    move v6, p2

    move v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-virtual/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;IZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public composeVideoRanges(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_trim_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "operation_compose_video"

    invoke-virtual {v0, v1, v3, v2}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-virtual/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public composeVideoRanges(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public composeVideos(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "operation_compose_video"

    invoke-virtual {v0, v1, v3, v2}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-virtual/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/core/k;->b(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public composeVideos(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->composeVideos(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public extractVideoToGIF(Ljava/lang/String;JJIIIIZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->compose_gif:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    const-string v3, "operation_compose_gif"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->mShortVideoComposerCore:Lcom/qiniu/pili/droid/shortvideo/core/k;

    move-object/from16 v6, p1

    move-wide/from16 v7, p2

    move-wide/from16 v9, p4

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v13, p8

    move/from16 v14, p9

    move/from16 v15, p10

    move-object/from16 v16, p11

    move-object/from16 v17, p12

    invoke-virtual/range {v5 .. v17}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/lang/String;JJIIIIZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method
