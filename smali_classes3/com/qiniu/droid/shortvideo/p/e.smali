.class public Lcom/qiniu/droid/shortvideo/p/e;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "TextureAlphaProcessor.java"


# instance fields
.field private y:F

.field private z:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/e;->y:F

    return-void
.end method


# virtual methods
.method public a(IF[FIZ)I
    .locals 3

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/e;->y:F

    iget p2, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    const v0, 0x8d40

    invoke-static {v0, p2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const p2, 0x8ce0

    const/16 v1, 0xde1

    const/4 v2, 0x0

    invoke-static {v0, p2, v1, p4, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    if-eqz p5, :cond_0

    const/16 p2, 0x4000

    invoke-static {p2}, Landroid/opengl/GLES20;->glClear(I)V

    :cond_0
    invoke-virtual {p0, p1, p3}, Lcom/qiniu/droid/shortvideo/p/g;->a(I[F)V

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return p4
.end method

.method protected b()V
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/e;->z:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/e;->y:F

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    return-void
.end method

.method protected i()[Ljava/lang/String;
    .locals 2

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    const-string v1, "precision mediump float;\nuniform sampler2D u_tex;\nvarying vec2 v_tex_coord;\nuniform float u_alpha;\nvoid main() {\n    gl_FragColor = texture2D(u_tex, v_tex_coord) * u_alpha;\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected r()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_alpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/e;->z:I

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->r()Z

    move-result v0

    return v0
.end method
