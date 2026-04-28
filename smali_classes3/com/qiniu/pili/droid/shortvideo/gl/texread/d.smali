.class public Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;
.super Ljava/lang/Object;
.source "Texture2DYuvReader.java"


# static fields
.field private static final n:Ljava/nio/FloatBuffer;


# instance fields
.field private a:Ljava/nio/FloatBuffer;

.field private final b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

.field private final c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

.field private final d:I

.field private final e:I

.field private final f:I

.field private g:I

.field private final h:Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;

.field private i:Z

.field private j:Ljava/nio/ByteBuffer;

.field private k:Ljava/nio/ByteBuffer;

.field private l:I

.field private m:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->n:Ljava/nio/FloatBuffer;

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a:Ljava/nio/FloatBuffer;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->h:Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->i:Z

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;->a()V

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

    const/16 p2, 0x1908

    invoke-direct {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;-><init>(I)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    const-string/jumbo p2, "varying vec2 interp_tc;\nattribute vec4 in_pos;\nattribute vec4 in_tc;\n\nuniform mat4 texMatrix;\n\nvoid main() {\n    gl_Position = in_pos;\n    interp_tc = (texMatrix * in_tc).xy;\n}\n"

    const-string v0, "precision mediump float;\nvarying vec2 interp_tc;\n\nuniform sampler2D oesTex;\nuniform vec2 xUnit;\nuniform vec4 coeffs;\n\nvoid main() {\n  gl_FragColor.r = coeffs.a + dot(coeffs.rgb,\n      texture2D(oesTex, interp_tc - 1.5 * xUnit).rgb);\n  gl_FragColor.g = coeffs.a + dot(coeffs.rgb,\n      texture2D(oesTex, interp_tc - 0.5 * xUnit).rgb);\n  gl_FragColor.b = coeffs.a + dot(coeffs.rgb,\n      texture2D(oesTex, interp_tc + 0.5 * xUnit).rgb);\n  gl_FragColor.a = coeffs.a + dot(coeffs.rgb,\n      texture2D(oesTex, interp_tc + 1.5 * xUnit).rgb);\n}\n"

    invoke-direct {p1, p2, v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b()V

    const-string/jumbo p2, "texMatrix"

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->d:I

    const-string/jumbo p2, "xUnit"

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->e:I

    const-string p2, "coeffs"

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->f:I

    const-string p2, "oesTex"

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const-string p1, "Initialize fragment shader uniform values."

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public a(I)Ljava/nio/ByteBuffer;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->h:Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;->a()V

    iget-boolean v1, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->i:Z

    if-nez v1, :cond_9

    iget v1, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    rem-int/lit8 v2, v1, 0x8

    if-nez v2, :cond_8

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->b()V

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->n:Ljava/nio/FloatBuffer;

    const-string v4, "in_pos"

    const/4 v5, 0x2

    invoke-virtual {v2, v4, v5, v3}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->a(Ljava/lang/String;ILjava/nio/FloatBuffer;)V

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a:Ljava/nio/FloatBuffer;

    const-string v4, "in_tc"

    invoke-virtual {v2, v4, v5, v3}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->a(Ljava/lang/String;ILjava/nio/FloatBuffer;)V

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    add-int/lit8 v3, v2, 0x3

    const/4 v4, 0x4

    div-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x7

    div-int/lit8 v2, v2, 0x8

    iget v6, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    add-int/lit8 v7, v6, 0x1

    div-int/2addr v7, v5

    add-int v11, v6, v7

    sget-object v6, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->b:[F

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/c;->a()[F

    move-result-object v8

    invoke-static {v6, v8}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/c;->a([F[F)[F

    move-result-object v6

    div-int/lit8 v10, v1, 0x4

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

    invoke-virtual {v8, v10, v11}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a(II)V

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

    invoke-virtual {v8}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->a()I

    move-result v8

    const v15, 0x8d40

    invoke-static {v15, v8}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const-string v8, "glBindFramebuffer"

    invoke-static {v8}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    const v8, 0x84c0

    invoke-static {v8}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v14, 0xde1

    move/from16 v8, p1

    invoke-static {v14, v8}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->d:I

    const/4 v13, 0x1

    const/4 v12, 0x0

    invoke-static {v8, v13, v12, v6, v12}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    invoke-static {v12, v12, v3, v8}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v3, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->e:I

    aget v8, v6, v12

    iget v9, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    aget v16, v6, v13

    div-float v9, v16, v9

    invoke-static {v3, v8, v9}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget v3, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->f:I

    const v8, 0x3de978d5    # 0.114f

    const/4 v9, 0x0

    const v14, 0x3e991687    # 0.299f

    const v15, 0x3f1645a2    # 0.587f

    invoke-static {v3, v14, v15, v8, v9}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    const/4 v3, 0x5

    invoke-static {v3, v12, v4}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    invoke-static {v12, v8, v2, v7}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->e:I

    aget v9, v6, v12

    const/high16 v14, 0x40000000    # 2.0f

    mul-float v9, v9, v14

    iget v15, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    int-to-float v15, v15

    div-float/2addr v9, v15

    aget v6, v6, v13

    mul-float v6, v6, v14

    div-float/2addr v6, v15

    invoke-static {v8, v9, v6}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget v6, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->f:I

    const v8, -0x41d2f1aa    # -0.169f

    const v9, -0x4156872b    # -0.331f

    const v14, 0x3eff7cee    # 0.499f

    const/high16 v15, 0x3f000000    # 0.5f

    invoke-static {v6, v8, v9, v14, v15}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    invoke-static {v3, v12, v4}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    div-int/lit8 v6, v1, 0x8

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    invoke-static {v6, v8, v2, v7}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->f:I

    const v6, -0x4129fbe7    # -0.418f

    const v7, -0x42597f63    # -0.0813f

    invoke-static {v2, v14, v6, v7, v15}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    invoke-static {v3, v12, v4}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a()Z

    move-result v2

    const v3, 0x88eb

    if-eqz v2, :cond_1

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->g:I

    if-nez v2, :cond_0

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iget v4, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int v2, v2, v4

    mul-int/lit8 v2, v2, 0x3

    div-int/2addr v2, v5

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(I)I

    move-result v2

    iput v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->g:I

    :cond_0
    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->g:I

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v2, 0x1908

    const/16 v4, 0x1401

    const/4 v14, 0x0

    const/4 v6, 0x0

    move v12, v2

    const/4 v2, 0x1

    move v13, v4

    const/16 v4, 0xde1

    invoke-static/range {v8 .. v14}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->read(IIIIIII)V

    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int v7, v7, v8

    mul-int/lit8 v7, v7, 0x3

    div-int/2addr v7, v5

    invoke-static {v3, v6, v7, v2}, Landroid/opengl/GLES30;->glMapBufferRange(IIII)Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    iput-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_1
    const/16 v4, 0xde1

    const/4 v6, 0x0

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_2

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int v2, v2, v7

    mul-int/lit8 v2, v2, 0x3

    div-int/2addr v2, v5

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    :cond_2
    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v14, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v12, 0x1908

    const/16 v13, 0x1401

    invoke-static/range {v8 .. v14}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    :goto_0
    const-string v2, "YuvReader.read"

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_3

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int v2, v2, v7

    mul-int/lit8 v2, v2, 0x3

    div-int/2addr v2, v5

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    :cond_3
    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->l:I

    iget v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int v7, v7, v8

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    :goto_1
    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int/lit8 v8, v7, 0x3

    div-int/2addr v8, v5

    if-ge v2, v8, :cond_4

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    mul-int v8, v2, v1

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    div-int/lit8 v9, v1, 0x2

    add-int/2addr v8, v9

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    iget v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->m:I

    mul-int/lit8 v2, v2, 0x3

    div-int/2addr v2, v5

    if-ge v7, v2, :cond_5

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    mul-int v8, v7, v1

    div-int/lit8 v9, v1, 0x2

    add-int/2addr v8, v9

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    add-int/2addr v8, v9

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :cond_6
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/GlUtil;->a()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v3}, Landroid/opengl/GLES30;->glUnmapBuffer(I)Z

    invoke-static {v3, v6}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    :cond_7
    const v1, 0x8d40

    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v4, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->k:Ljava/nio/ByteBuffer;

    return-object v1

    :cond_8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid stride, must be a multiple of 8"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "YuvReader.read called on released object"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw v1

    :goto_4
    goto :goto_3
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->h:Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/e;->a()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->i:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->c:Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/a;->a()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/b;->b()V

    return-void
.end method
