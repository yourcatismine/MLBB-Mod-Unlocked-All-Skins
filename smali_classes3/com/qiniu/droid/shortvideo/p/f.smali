.class public Lcom/qiniu/droid/shortvideo/p/f;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "TextureColorProcessor.java"


# instance fields
.field private A:F

.field private B:I

.field private y:F

.field private z:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/f;->y:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/f;->z:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/f;->A:F

    return-void
.end method


# virtual methods
.method public a(IFFF)I
    .locals 0

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/f;->y:F

    iput p3, p0, Lcom/qiniu/droid/shortvideo/p/f;->z:F

    iput p4, p0, Lcom/qiniu/droid/shortvideo/p/f;->A:F

    invoke-virtual {p0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    return p1
.end method

.method protected b()V
    .locals 5

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/f;->B:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/f;->y:F

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/f;->z:F

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/f;->A:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3, v4}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    return-void
.end method

.method protected i()[Ljava/lang/String;
    .locals 2

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    const-string v1, "precision mediump float;\nuniform vec4 u_color;\nvoid main() {\n    gl_FragColor = u_color;\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected r()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_color"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/f;->B:I

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->r()Z

    move-result v0

    return v0
.end method
