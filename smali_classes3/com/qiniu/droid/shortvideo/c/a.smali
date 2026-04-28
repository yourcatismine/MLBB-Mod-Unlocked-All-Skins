.class public final Lcom/qiniu/droid/shortvideo/c/a;
.super Ljava/lang/Object;
.source "ScreenRecorder.java"


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:Landroid/media/projection/MediaProjection;

.field private e:Landroid/hardware/display/VirtualDisplay;


# direct methods
.method public constructor <init>(IIILandroid/media/projection/MediaProjection;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/c/a;->a:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/c/a;->b:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/c/a;->c:I

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/c/a;->d:Landroid/media/projection/MediaProjection;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/c/a;->e:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/c/a;->d:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    :cond_1
    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 9

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/c/a;->d:Landroid/media/projection/MediaProjection;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/c/a;->a:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/c/a;->b:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/c/a;->c:I

    const-string v1, "ScreenRecorder-display"

    const/16 v5, 0x10

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/c/a;->e:Landroid/hardware/display/VirtualDisplay;

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "created virtual display: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/c/a;->e:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecorder"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
