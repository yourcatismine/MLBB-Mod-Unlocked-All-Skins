.class public Lcom/qiniu/droid/shortvideo/g/a;
.super Ljava/lang/Object;
.source "GLBaseDrawer.java"


# instance fields
.field protected a:I

.field protected b:I

.field protected c:Lcom/qiniu/droid/shortvideo/e/b;

.field protected d:Lcom/qiniu/droid/shortvideo/e/c;

.field protected e:Lcom/qiniu/droid/shortvideo/e/a;

.field protected f:I

.field protected g:I

.field protected h:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\n\nvoid main() {\n    gl_FragColor = texture2D(inputTexture, textureCoordinate);\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/g/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/e/b;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/e/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    new-instance p1, Lcom/qiniu/droid/shortvideo/e/c;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/e/c;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->d:Lcom/qiniu/droid/shortvideo/e/c;

    return-void
.end method

.method private c(IZ)V
    .locals 3

    iget v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->a:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/g/a;->b:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    invoke-static {v0, v0, v0, p2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p2, 0x4000

    invoke-static {p2}, Landroid/opengl/GLES20;->glClear(I)V

    :cond_0
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/e/b;->d()V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/g/a;->d:Lcom/qiniu/droid/shortvideo/e/c;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->f:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/g/a;->g:I

    invoke-virtual {p2, v0, v1}, Lcom/qiniu/droid/shortvideo/e/c;->b(II)V

    invoke-virtual {p0, p1}, Lcom/qiniu/droid/shortvideo/g/a;->a(I)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/g/a;->c()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/g/a;->d()V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->d:Lcom/qiniu/droid/shortvideo/e/c;

    iget p2, p0, Lcom/qiniu/droid/shortvideo/g/a;->f:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->g:I

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/e/c;->a(II)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/e/b;->c()V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0xde1

    return v0
.end method

.method protected a(I)V
    .locals 1

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/g/a;->a()I

    move-result v0

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->h:I

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method public a(II)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->a:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/g/a;->b:I

    return-void
.end method

.method public a(IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/g/a;->c(IZ)V

    return-void
.end method

.method public b(IZ)I
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->b()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->b()I

    move-result v0

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/g/a;->c(IZ)V

    const/4 p1, 0x0

    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/e/a;->d()I

    move-result p1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GLFrameBuffer is not create"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/b;->a()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "aPosition"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->a(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->f:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "aTextureCoord"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->a(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->g:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "inputTexture"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->h:I

    return-void
.end method

.method public b(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->e()I

    move-result v0

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->c()I

    move-result v0

    if-ne v0, p2, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    :cond_1
    new-instance v0, Lcom/qiniu/droid/shortvideo/e/a;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/e/a;-><init>(II)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    return-void
.end method

.method protected c()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x5

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    return-void
.end method

.method protected d()V
    .locals 2

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/g/a;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/b;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->e:Lcom/qiniu/droid/shortvideo/e/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/e/a;->a()V

    :cond_0
    return-void
.end method
