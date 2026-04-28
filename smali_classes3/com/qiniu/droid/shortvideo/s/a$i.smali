.class Lcom/qiniu/droid/shortvideo/s/a$i;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "i"
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:I


# direct methods
.method public constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->a:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->b:I

    iput p4, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->c:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->c:I

    return v0
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->a:I

    return v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a$i;->b:I

    return v0
.end method
