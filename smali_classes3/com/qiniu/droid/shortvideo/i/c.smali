.class public Lcom/qiniu/droid/shortvideo/i/c;
.super Lcom/qiniu/droid/shortvideo/i/e;
.source "GLFadeTransition.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "attribute vec4 aPosition;           \nattribute vec4 aTextureCoord;       \nvarying vec2 textureCoordinate;     \nvoid main() {\n    gl_Position = aPosition;\n    textureCoordinate = aTextureCoord.xy;\n}"

    const-string v1, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D inputTexture;\nuniform sampler2D targetTexture;\nuniform float progress;\n\nvoid main(){\n    vec4 fromColor =  texture2D(inputTexture,textureCoordinate);\n    fromColor.a = 1.0 - progress;\n    vec4 toColor =  texture2D(targetTexture,textureCoordinate);\n    toColor.a = progress;\n    gl_FragColor = mix(fromColor, toColor, progress);\n}"

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/i/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
