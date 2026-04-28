.class public Lorg/webrtc/GlClearWorkaround;
.super Ljava/lang/Object;
.source "GlClearWorkaround.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;
    }
.end annotation


# static fields
.field private static final DEFAULT_FRAGMENT_SHADER_STRING:Ljava/lang/String; = "#ifdef GL_ES\nprecision mediump float;\n#endif\nuniform vec4 u_clear_color;\nvoid main(void) {\n  gl_FragColor = u_clear_color;\n}\n"

.field private static final DEFAULT_VERTEX_SHADER_STRING:Ljava/lang/String; = "#ifdef GL_ES\nprecision mediump float;\n#endif\nuniform float u_clear_depth;\nattribute vec4 a_position;\nvoid main(void) {\n  gl_Position = vec4(a_position.x, a_position.y, u_clear_depth, 1.0);\n}\n"

.field private static final FULL_RECTANGLE_BUFFER:Ljava/nio/FloatBuffer;


# instance fields
.field private currentShader:Lorg/webrtc/GlShader;

.field private mHasInit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lorg/webrtc/GlUtil;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lorg/webrtc/GlClearWorkaround;->FULL_RECTANGLE_BUFFER:Ljava/nio/FloatBuffer;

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

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/webrtc/GlClearWorkaround;->mHasInit:Z

    return-void
.end method

.method private createShader()Lorg/webrtc/GlShader;
    .locals 3

    new-instance v0, Lorg/webrtc/GlShader;

    const-string v1, "#ifdef GL_ES\nprecision mediump float;\n#endif\nuniform float u_clear_depth;\nattribute vec4 a_position;\nvoid main(void) {\n  gl_Position = vec4(a_position.x, a_position.y, u_clear_depth, 1.0);\n}\n"

    const-string v2, "#ifdef GL_ES\nprecision mediump float;\n#endif\nuniform vec4 u_clear_color;\nvoid main(void) {\n  gl_FragColor = u_clear_color;\n}\n"

    invoke-direct {v0, v1, v2}, Lorg/webrtc/GlShader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static isNeedWorkaround()Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    sget-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusEnable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object v0

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    sget-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusDisable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object v0

    :cond_1
    const/16 v0, 0x1f00

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mali"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "arm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusDisable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object v0

    :cond_3
    :goto_0
    sget-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusEnable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object v0
.end method

.method private prepareShader()V
    .locals 8

    invoke-direct {p0}, Lorg/webrtc/GlClearWorkaround;->createShader()Lorg/webrtc/GlShader;

    move-result-object v0

    iput-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    invoke-virtual {v0}, Lorg/webrtc/GlShader;->useProgram()V

    const-string v1, "Create shader"

    invoke-static {v1}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    const-string v1, "a_position"

    invoke-virtual {v0, v1}, Lorg/webrtc/GlShader;->getAttribLocation(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Lorg/webrtc/GlClearWorkaround;->FULL_RECTANGLE_BUFFER:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const-string v0, "Prepare shader"

    invoke-static {v0}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized clear(IIIFFFFFI)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lorg/webrtc/GlClearWorkaround;->mHasInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lorg/webrtc/GlClearWorkaround;->prepareShader()V

    :cond_1
    iget-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    invoke-virtual {v0}, Lorg/webrtc/GlShader;->useProgram()V

    iget-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    const-string/jumbo v1, "u_clear_depth"

    invoke-virtual {v0, v1}, Lorg/webrtc/GlShader;->getUniformLocation(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0, p8}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget-object p8, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    const-string/jumbo v0, "u_clear_color"

    invoke-virtual {p8, v0}, Lorg/webrtc/GlShader;->getUniformLocation(Ljava/lang/String;)I

    move-result p8

    invoke-static {p8, p4, p5, p6, p7}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    and-int/lit16 p4, p3, 0x4000

    const/4 p5, 0x0

    if-nez p4, :cond_2

    invoke-static {p5, p5, p5, p5}, Landroid/opengl/GLES20;->glColorMask(ZZZZ)V

    :cond_2
    const-string p4, "before depth test"

    invoke-static {p4}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    and-int/lit16 p4, p3, 0x100

    const/16 p6, 0x207

    const/16 p7, 0xb71

    if-eqz p4, :cond_3

    invoke-static {p7}, Landroid/opengl/GLES20;->glEnable(I)V

    invoke-static {p6}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    goto :goto_0

    :cond_3
    invoke-static {p7}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 p4, 0x200

    invoke-static {p4}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    :goto_0
    const-string p4, "before stencil test"

    invoke-static {p4}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    and-int/lit16 p3, p3, 0x400

    const/16 p4, 0xb90

    const/16 p7, 0x1e00

    if-eqz p3, :cond_4

    invoke-static {p4}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 p3, 0xff

    invoke-static {p6, p9, p3}, Landroid/opengl/GLES20;->glStencilFunc(III)V

    const/16 p3, 0x1e01

    invoke-static {p7, p7, p3}, Landroid/opengl/GLES20;->glStencilOp(III)V

    goto :goto_1

    :cond_4
    invoke-static {p4}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {p7, p7, p7}, Landroid/opengl/GLES20;->glStencilOp(III)V

    invoke-static {p5}, Landroid/opengl/GLES20;->glStencilMask(I)V

    :goto_1
    const-string p3, "before clear workaround"

    invoke-static {p3}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    const/16 p3, 0xb44

    invoke-static {p3}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 p3, 0xbe2

    invoke-static {p3}, Landroid/opengl/GLES20;->glDisable(I)V

    const p3, 0x8037

    invoke-static {p3}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {p5, p5, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 p1, 0x5

    const/4 p2, 0x4

    invoke-static {p1, p5, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    const-string p1, "after clear workaround"

    invoke-static {p1}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized init()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lorg/webrtc/GlClearWorkaround;->mHasInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/webrtc/GlClearWorkaround;->mHasInit:Z

    iget-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/webrtc/GlShader;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/webrtc/GlClearWorkaround;->currentShader:Lorg/webrtc/GlShader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
