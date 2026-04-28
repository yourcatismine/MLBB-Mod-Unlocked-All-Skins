.class public Lcom/qiniu/droid/shortvideo/i/d;
.super Lcom/qiniu/droid/shortvideo/i/e;
.source "GLSlideDirectionalTransition.java"


# instance fields
.field private n:I

.field private o:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\nuniform sampler2D targetTexture;\nuniform float progress;\n\n//\u7b2c\u4e00\u4e2a\u8868\u793a\u5de6\u53f3\u79fb\u52a8\uff0c-1\u8868\u793a\u53f3\u79fb\uff0c0\u8868\u793a\u7981\u6b62\uff0c1\u8868\u793a\u5de6\u79fb\n//\u7b2c\u4e8c\u4e2a\u8868\u793a\u4e0a\u4e0b\u79fb\u52a8\uff0c-1\u8868\u793a\u4e0a\u79fb\uff0c0\u8868\u793a\u7981\u6b62\uff0c1\u8868\u793a\u4e0b\u79fb\nuniform vec2 direction;\n\nvec4 transition () {\n    vec2 p = textureCoordinate + progress * sign(direction);\n    vec2 f = fract(p);\n    return mix(\n    texture2D(targetTexture, f),\n    texture2D(inputTexture, f),\n    step(0.0, p.y) * step(p.y, 1.0) * step(0.0, p.x) * step(p.x, 1.0)\n    );\n}\n\n\nvoid main(){\n    gl_FragColor = transition();\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/i/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(FF)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/i/d;->o:[F

    return-void
.end method

.method protected a(I)V
    .locals 3

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/i/e;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/d;->n:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/i/d;->o:[F

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Landroid/opengl/GLES20;->glUniform2fv(II[FI)V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/i/e;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "direction"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/d;->n:I

    return-void
.end method
