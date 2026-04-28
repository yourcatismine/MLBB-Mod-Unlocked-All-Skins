.class public Lcom/qiniu/droid/shortvideo/h/a;
.super Lcom/qiniu/droid/shortvideo/g/a;
.source "GLScaleTypeDrawer.java"


# instance fields
.field private i:I

.field private j:Lcom/qiniu/droid/shortvideo/f/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string/jumbo v0, "uniform mat4 uMVPMatrix;        \nattribute vec4 aPosition;       \nattribute vec4 aTextureCoord;   \nvarying vec2 textureCoordinate; \nvoid main() {\n    gl_Position = uMVPMatrix * aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\n\nvoid main() {\n    gl_FragColor = texture2D(inputTexture, textureCoordinate);\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/g/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/f/b;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/f/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->j:Lcom/qiniu/droid/shortvideo/f/b;

    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 3

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/g/a;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/h/a;->i:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->j:Lcom/qiniu/droid/shortvideo/f/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/f/a;->a()[F

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method

.method public a(II)V
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/g/a;->a(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->j:Lcom/qiniu/droid/shortvideo/f/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/f/a;->b(II)V

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/f/b$a;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->j:Lcom/qiniu/droid/shortvideo/f/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/f/b;->a(Lcom/qiniu/droid/shortvideo/f/b$a;)V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/g/a;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string/jumbo v1, "uMVPMatrix"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->i:I

    return-void
.end method

.method public c(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/h/a;->j:Lcom/qiniu/droid/shortvideo/f/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/f/a;->a(II)V

    return-void
.end method
