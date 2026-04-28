.class public Lcom/qiniu/droid/shortvideo/i/a;
.super Lcom/qiniu/droid/shortvideo/i/e;
.source "GLCircleCropTransition.java"


# instance fields
.field private n:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\n\nconst vec4 bgColor = vec4(0.0, 0.0, 0.0, 1.0);\n\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\nuniform float progress;\nuniform float ratio;\n\n\nvec4 transition() {\n    float s = pow(2.0 * abs(progress - 0.5), 3.0);\n    vec2 ratio2 = vec2(1.0, 1.0 / ratio);\n    float dist = length((vec2(textureCoordinate) - 0.5) * ratio2);\n    return mix(\n        texture2D(inputTexture,textureCoordinate),\n        bgColor,\n        step(s, dist)\n    );\n}\n\nvoid main(){\n    gl_FragColor = transition();\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/i/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 2

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/i/e;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/a;->n:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->a:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget v1, p0, Lcom/qiniu/droid/shortvideo/g/a;->b:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/i/e;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "ratio"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/a;->n:I

    return-void
.end method
