.class Lcom/qiniu/pili/droid/shortvideo/core/m$a;
.super Ljava/lang/Object;
.source "ShortVideoEditorCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private a:[Lcom/qiniu/droid/shortvideo/p/d;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field final synthetic c:Lcom/qiniu/droid/shortvideo/s/d;

.field final synthetic d:Lcom/qiniu/pili/droid/shortvideo/core/m;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Lcom/qiniu/droid/shortvideo/s/d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawFrame(IIIJ[F)I
    .locals 18

    move-object/from16 v1, p0

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/d;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v0, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v3

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    invoke-interface/range {v3 .. v9}, Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;->onSaveFrame(IIIJ[F)I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move/from16 v0, p1

    :goto_0
    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v3, :cond_1

    move v4, v0

    move/from16 v5, p2

    move/from16 v6, p3

    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    invoke-interface/range {v3 .. v9}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v3

    if-lez v3, :cond_1

    move v0, v3

    :cond_1
    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/s/d;->i()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-virtual {v3, v4, v5}, Lcom/qiniu/droid/shortvideo/s/d;->a(II)V

    goto :goto_1

    :cond_2
    move/from16 v4, p2

    move/from16 v5, p3

    :goto_1
    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v6, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v6}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/qiniu/droid/shortvideo/s/d;->c(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    const-wide/16 v6, 0x3e8

    div-long v6, p4, v6

    const/4 v8, 0x1

    invoke-virtual {v3, v0, v6, v7, v8}, Lcom/qiniu/droid/shortvideo/s/d;->a(IJZ)I

    move-result v0

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/m;->h(Lcom/qiniu/pili/droid/shortvideo/core/m;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v6, 0x0

    if-nez v3, :cond_5

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/m;->i(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/r/b;->b()I

    move-result v3

    iget-object v7, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v7}, Lcom/qiniu/pili/droid/shortvideo/core/m;->i(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/b;

    move-result-object v7

    invoke-virtual {v7}, Lcom/qiniu/droid/shortvideo/r/b;->c()I

    move-result v7

    iget-object v8, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v8}, Lcom/qiniu/pili/droid/shortvideo/core/m;->j(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v8

    mul-int/lit8 v9, v3, 0x2

    sub-int/2addr v8, v9

    iget-object v9, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v9}, Lcom/qiniu/pili/droid/shortvideo/core/m;->k(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v9

    mul-int/lit8 v10, v7, 0x2

    sub-int/2addr v9, v10

    iget-object v10, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v10}, Lcom/qiniu/pili/droid/shortvideo/core/m;->h(Lcom/qiniu/pili/droid/shortvideo/core/m;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [Lcom/qiniu/droid/shortvideo/p/d;

    iput-object v10, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v10, 0x0

    :goto_2
    iget-object v11, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    array-length v11, v11

    if-ge v10, v11, :cond_5

    iget-object v11, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v11}, Lcom/qiniu/pili/droid/shortvideo/core/m;->h(Lcom/qiniu/pili/droid/shortvideo/core/m;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-virtual {v11}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a()Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getX()F

    move-result v12

    int-to-float v13, v3

    sub-float/2addr v12, v13

    invoke-virtual {v11}, Landroid/view/View;->getY()F

    move-result v13

    int-to-float v14, v7

    sub-float/2addr v13, v14

    new-instance v14, Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v15, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v15, v11}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v15

    invoke-direct {v14, v15}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v14, v6}, Lcom/qiniu/droid/shortvideo/p/d;->b(Z)V

    invoke-virtual {v11}, Landroid/view/View;->getAlpha()F

    move-result v15

    invoke-virtual {v14, v15}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    invoke-virtual {v11}, Landroid/view/View;->getRotation()F

    move-result v15

    float-to-int v15, v15

    int-to-float v15, v15

    invoke-virtual {v14, v15}, Lcom/qiniu/droid/shortvideo/p/d;->a(F)V

    invoke-virtual {v11}, Landroid/view/View;->getScaleX()F

    move-result v15

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v15, v16, v15

    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v15, v15, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v15, v6

    add-float/2addr v12, v15

    int-to-float v15, v8

    div-float/2addr v12, v15

    invoke-virtual {v11}, Landroid/view/View;->getScaleY()F

    move-result v17

    sub-float v16, v16, v17

    invoke-virtual {v11}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float v16, v16, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v16, v16, v6

    add-float v13, v13, v16

    int-to-float v6, v9

    div-float/2addr v13, v6

    invoke-virtual {v14, v12, v13}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    invoke-virtual {v11}, Landroid/view/View;->getScaleX()F

    move-result v12

    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v13

    int-to-float v13, v13

    mul-float v12, v12, v13

    div-float/2addr v12, v15

    invoke-virtual {v11}, Landroid/view/View;->getScaleY()F

    move-result v13

    invoke-virtual {v11}, Landroid/view/View;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v13, v13, v11

    div-float/2addr v13, v6

    invoke-virtual {v14, v12, v13}, Lcom/qiniu/droid/shortvideo/p/d;->c(FF)V

    iget-object v6, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v6}, Lcom/qiniu/pili/droid/shortvideo/core/m;->l(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v6}, Lcom/qiniu/pili/droid/shortvideo/core/m;->l(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v6

    goto :goto_3

    :cond_3
    move v6, v4

    :goto_3
    iget-object v11, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v11}, Lcom/qiniu/pili/droid/shortvideo/core/m;->m(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v11

    if-eqz v11, :cond_4

    iget-object v11, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v11}, Lcom/qiniu/pili/droid/shortvideo/core/m;->m(Lcom/qiniu/pili/droid/shortvideo/core/m;)I

    move-result v11

    goto :goto_4

    :cond_4
    move v11, v5

    :goto_4
    invoke-virtual {v14, v6, v11}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-virtual {v14}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    iget-object v6, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    aput-object v14, v6, v10

    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    goto/16 :goto_2

    :cond_5
    const/4 v6, 0x0

    :goto_5
    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    array-length v3, v3

    if-ge v6, v3, :cond_7

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/m;->h(Lcom/qiniu/pili/droid/shortvideo/core/m;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-static/range {p4 .. p5}, Lcom/qiniu/droid/shortvideo/u/k;->c(J)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a(J)Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    aget-object v3, v3, v6

    invoke-virtual {v3, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result v0

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_7
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    monitor-exit v2

    return v0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method public onSurfaceChanged(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;->onSaveSurfaceChanged(II)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_1
    return-void
.end method

.method public onSurfaceCreated()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;->onSaveSurfaceCreated()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_1
    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->d:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;->onSaveSurfaceDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->a()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->a:[Lcom/qiniu/droid/shortvideo/p/d;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_3
    return-void
.end method
