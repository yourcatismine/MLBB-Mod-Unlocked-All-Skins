.class public Lcom/ss/bytertc/engine/utils/GPUUtil;
.super Ljava/lang/Object;
.source "GPUUtil.java"


# static fields
.field private static glRenderer:Ljava/lang/String; = "unknown"

.field private static glVendor:Ljava/lang/String; = "unknown"

.field private static initialized:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Initialize()V
    .locals 22

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->initialized:Z

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v3, :cond_1

    :try_start_1
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, v4, :cond_0

    goto :goto_2

    :cond_0
    const/4 v4, 0x0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v4, v3

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    goto/16 :goto_9

    :catch_0
    move-exception v0

    move-object v4, v3

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x0

    goto/16 :goto_7

    :cond_1
    :goto_2
    const/4 v4, 0x1

    :goto_3
    if-eqz v4, :cond_9

    :try_start_2
    invoke-static {v1}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v13, :cond_8

    :try_start_3
    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v13, v5, :cond_8

    const/4 v14, 0x2

    new-array v5, v14, [I

    invoke-static {v13, v5, v1, v5, v0}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v5

    if-eqz v5, :cond_7

    const/16 v5, 0xd

    new-array v6, v5, [I

    const/16 v5, 0x3024

    aput v5, v6, v1

    const/16 v5, 0x8

    aput v5, v6, v0

    const/16 v7, 0x3023

    aput v7, v6, v14

    const/4 v15, 0x3

    aput v5, v6, v15

    const/16 v7, 0x3022

    const/16 v16, 0x4

    aput v7, v6, v16

    const/4 v12, 0x5

    aput v5, v6, v12

    const/4 v7, 0x6

    const/16 v8, 0x3021

    aput v8, v6, v7

    const/4 v7, 0x7

    aput v5, v6, v7

    const/16 v7, 0x3040

    aput v7, v6, v5

    const/16 v5, 0x9

    aput v16, v6, v5

    const/16 v5, 0xa

    const/16 v7, 0x3033

    aput v7, v6, v5

    const/16 v5, 0xb

    aput v0, v6, v5

    const/16 v5, 0xc

    const/16 v17, 0x3038

    aput v17, v6, v5

    new-array v11, v0, [I

    new-array v10, v0, [Landroid/opengl/EGLConfig;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-object v5, v13

    move-object v8, v10

    move-object/from16 v20, v10

    move/from16 v10, v19

    move-object/from16 v19, v11

    const/4 v2, 0x5

    move/from16 v12, v18

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    if-eqz v5, :cond_6

    aget v5, v19, v1

    if-lez v5, :cond_5

    aget-object v5, v20, v1

    new-array v6, v15, [I

    const/16 v7, 0x3098

    aput v7, v6, v1

    aput v14, v6, v0

    aput v17, v6, v14

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v13, v5, v7, v6, v1}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v3

    if-eqz v3, :cond_4

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v3, v6, :cond_4

    new-array v2, v2, [I

    const/16 v6, 0x3057

    aput v6, v2, v1

    aput v0, v2, v0

    const/16 v6, 0x3056

    aput v6, v2, v14

    aput v0, v2, v15

    aput v17, v2, v16

    invoke-static {v13, v5, v2, v1}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_3

    :try_start_4
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v2, v0, :cond_3

    invoke-static {v13, v2, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v1, v2

    move-object v2, v13

    goto/16 :goto_6

    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglMakeCurrent error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglCreatePbufferSurface error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    move v1, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v13

    goto/16 :goto_9

    :catch_1
    move-exception v0

    move v1, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v13

    goto/16 :goto_7

    :cond_4
    :try_start_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglCreateContext error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "no egl config chosen"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglChooseConfig error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglInitialize error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "eglGetDisplay error"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move v1, v4

    move-object v2, v13

    goto :goto_4

    :catch_2
    move-exception v0

    move v1, v4

    move-object v2, v13

    goto :goto_5

    :catchall_3
    move-exception v0

    move v1, v4

    const/4 v2, 0x0

    :goto_4
    move-object v4, v3

    goto/16 :goto_0

    :catch_3
    move-exception v0

    move v1, v4

    const/4 v2, 0x0

    :goto_5
    move-object v4, v3

    goto/16 :goto_1

    :cond_9
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    :try_start_6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x16

    if-le v0, v5, :cond_a

    const/16 v0, 0x1f00

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->glVendor:Ljava/lang/String;

    const/16 v0, 0x1f01

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->glRenderer:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :cond_a
    if-eqz v4, :cond_f

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v0, v4, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    if-eqz v1, :cond_b

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v0, :cond_b

    invoke-static {v2, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_b
    if-eqz v3, :cond_c

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v3, v0, :cond_c

    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_c
    if-eqz v2, :cond_f

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v2, v0, :cond_f

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object/from16 v21, v3

    move-object v3, v1

    move v1, v4

    move-object/from16 v4, v21

    goto :goto_9

    :catch_4
    move-exception v0

    move-object/from16 v21, v3

    move-object v3, v1

    move v1, v4

    move-object/from16 v4, v21

    goto :goto_7

    :catchall_5
    move-exception v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_9

    :catch_5
    move-exception v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_7
    :try_start_7
    const-string v5, "gpm"

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-eqz v1, :cond_f

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v0, v1, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    if-eqz v3, :cond_d

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v3, v0, :cond_d

    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_d
    if-eqz v4, :cond_e

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v4, v0, :cond_e

    invoke-static {v2, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_e
    if-eqz v2, :cond_f

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v2, v0, :cond_f

    :goto_8
    invoke-static {v2}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_f
    return-void

    :catchall_6
    move-exception v0

    :goto_9
    if-eqz v1, :cond_12

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v1, v5, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    if-eqz v3, :cond_10

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v3, v1, :cond_10

    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_10
    if-eqz v4, :cond_11

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v4, v1, :cond_11

    invoke-static {v2, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_11
    if-eqz v2, :cond_12

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v2, v1, :cond_12

    invoke-static {v2}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_12
    goto :goto_b

    :goto_a
    throw v0

    :goto_b
    goto :goto_a
.end method

.method public static getGPURenderer()Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->initialized:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/ss/bytertc/engine/utils/GPUUtil;->Initialize()V

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->glRenderer:Ljava/lang/String;

    return-object v0
.end method

.method public static getGPURendererFallback()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/GPUUtil;->glRenderer:Ljava/lang/String;

    return-object v0
.end method
