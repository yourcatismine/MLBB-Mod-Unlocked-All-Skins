.class public Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;
.super Ljava/lang/Object;
.source "GlTextureFrameBuffer.java"


# instance fields
.field private final a:I

.field private final b:I

.field private final c:I

.field private d:I

.field private e:I


# direct methods
.method public constructor <init>(I)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    packed-switch p1, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid pixel format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->c:I

    const/16 p1, 0xde1

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->b(I)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->b:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->d:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->e:I

    const/4 v2, 0x1

    new-array v3, v2, [I

    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    aget v2, v3, v1

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a:I

    const v3, 0x8d40

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const-string v2, "Generate framebuffer"

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    const v2, 0x8ce0

    invoke-static {v3, v2, p1, v0, v1}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    const-string p1, "Attach texture to framebuffer"

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1907
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a:I

    return v0
.end method

.method public a(II)V
    .locals 12

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->d:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->e:I

    if-ne p2, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->d:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->e:I

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const-string v0, "glBindFramebuffer"

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->b:I

    const/16 v2, 0xde1

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v9, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->c:I

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x1401

    const/4 v11, 0x0

    move v5, v9

    move v6, p1

    move v7, p2

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result p1

    const p2, 0x8cd5

    if-ne p1, p2, :cond_1

    const/4 p1, 0x0

    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void

    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Framebuffer not complete, status: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->b:I

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    new-array v1, v0, [I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a:I

    aput v2, v1, v3

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->d:I

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->e:I

    return-void
.end method
