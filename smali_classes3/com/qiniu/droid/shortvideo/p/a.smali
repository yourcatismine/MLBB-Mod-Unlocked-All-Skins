.class public Lcom/qiniu/droid/shortvideo/p/a;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "ExternalTextureNormalizer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    return-void
.end method


# virtual methods
.method protected i()[Ljava/lang/String;
    .locals 2

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES u_tex;\nvarying vec2 v_tex_coord;\nvoid main() {\n  gl_FragColor = texture2D(u_tex, v_tex_coord);\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected k()I
    .locals 1

    const v0, 0x8d65

    return v0
.end method
