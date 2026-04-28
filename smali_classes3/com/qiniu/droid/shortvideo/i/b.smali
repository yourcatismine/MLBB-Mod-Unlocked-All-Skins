.class public Lcom/qiniu/droid/shortvideo/i/b;
.super Lcom/qiniu/droid/shortvideo/i/e;
.source "GLFadeColorTransition.java"


# instance fields
.field private n:I

.field private o:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\n\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\nuniform float progress;\nuniform vec4 color;\n\nvec4 transition () {\n    if(progress <= 0.5){\n        return mix(vec4(color), texture2D(inputTexture, textureCoordinate), smoothstep(0.5, 0.0, progress));\n    }else{\n        return mix(vec4(color), texture2D(inputTexture, textureCoordinate), smoothstep(0.5, 1.0, progress));\n    }\n}\n\nvoid main(){\n    gl_FragColor = transition();\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/i/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/i/b;->o:[F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected a(I)V
    .locals 3

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/i/e;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/b;->n:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/i/b;->o:[F

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    return-void
.end method

.method public a([F)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/i/b;->o:[F

    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/i/e;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "color"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/b;->n:I

    return-void
.end method
