.class public Lcom/qiniu/droid/shortvideo/i/f;
.super Lcom/qiniu/droid/shortvideo/i/e;
.source "GLWipeDirectionalTransition.java"


# instance fields
.field private n:I

.field private o:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\nuniform sampler2D targetTexture;\nuniform float progress;\n\n//1\u8868\u793a\u4ece\u5de6\u5411\u53f3\uff0c2\u8868\u793a\u4ece\u53f3\u5411\u5de6\uff0c3\u8868\u793a\u4ece\u4e0a\u5411\u4e0b\uff0c4\u8868\u793a\u4ece\u4e0b\u5411\u4e0a\nuniform int direction;\n\nvec4 transition() {\n    vec2 p=textureCoordinate/vec2(1.0).xy;\n    vec4 a=texture2D(inputTexture, p);\n    vec4 b=texture2D(targetTexture, p);\n    if(direction == 1){\n        return mix(a, b, step(0.0+p.x,progress));\n    }else if(direction == 2){\n        return mix(a, b, step(1.0-p.x,progress));\n    }else if(direction == 3){\n        return mix(a, b, step(1.0-p.y,progress));\n    }else {\n        return mix(a, b, step(0.0+p.y,progress));\n    }\n}\n\nvoid main(){\n    gl_FragColor = transition();\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/i/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/i/e;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/f;->n:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/i/f;->o:I

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/i/e;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "direction"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/f;->n:I

    return-void
.end method

.method public c(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/i/f;->o:I

    return-void
.end method
