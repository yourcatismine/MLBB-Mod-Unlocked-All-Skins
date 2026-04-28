.class Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;
.super Ljava/lang/Object;
.source "PLPaintView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLPaintView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/graphics/Paint;

.field private b:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;Landroid/graphics/Paint;Landroid/graphics/Path;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->a:Landroid/graphics/Paint;

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->b:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/Paint;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->a:Landroid/graphics/Paint;

    return-object v0
.end method

.method public b()Landroid/graphics/Path;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->b:Landroid/graphics/Path;

    return-object v0
.end method
