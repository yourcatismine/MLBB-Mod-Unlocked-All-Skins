.class Lcom/qiniu/droid/shortvideo/j/e$b;
.super Ljava/lang/Object;
.source "ImageTrack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/e;->a([Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/j/e$c;J)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/e$c;

.field final synthetic b:[I

.field final synthetic c:[Lcom/qiniu/droid/shortvideo/j/d;

.field final synthetic d:J

.field final synthetic e:Lcom/qiniu/droid/shortvideo/j/e;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/e;Lcom/qiniu/droid/shortvideo/j/e$c;[I[Lcom/qiniu/droid/shortvideo/j/d;J)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->e:Lcom/qiniu/droid/shortvideo/j/e;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->a:Lcom/qiniu/droid/shortvideo/j/e$c;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->b:[I

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->c:[Lcom/qiniu/droid/shortvideo/j/d;

    iput-wide p5, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->a:Lcom/qiniu/droid/shortvideo/j/e$c;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->b:[I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->c:[Lcom/qiniu/droid/shortvideo/j/d;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result v2

    aput v2, v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->c:[Lcom/qiniu/droid/shortvideo/j/d;

    array-length v2, v0

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->b:[I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->e:Lcom/qiniu/droid/shortvideo/j/e;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result v4

    iget-wide v6, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->d:J

    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->a:Lcom/qiniu/droid/shortvideo/j/e$c;

    const/4 v5, -0x1

    invoke-static/range {v3 .. v8}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/droid/shortvideo/j/e;IIJLcom/qiniu/droid/shortvideo/j/e$c;)I

    move-result v0

    aput v0, v2, v1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->b:[I

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->e:Lcom/qiniu/droid/shortvideo/j/e;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result v5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->c:[Lcom/qiniu/droid/shortvideo/j/d;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/d;->a()I

    move-result v6

    iget-wide v7, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->d:J

    iget-object v9, p0, Lcom/qiniu/droid/shortvideo/j/e$b;->a:Lcom/qiniu/droid/shortvideo/j/e$c;

    invoke-static/range {v4 .. v9}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/droid/shortvideo/j/e;IIJLcom/qiniu/droid/shortvideo/j/e$c;)I

    move-result v0

    aput v0, v2, v1

    :goto_0
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    return-void
.end method
