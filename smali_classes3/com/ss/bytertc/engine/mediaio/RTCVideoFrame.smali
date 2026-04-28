.class public Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
.super Lcom/ss/bytertc/engine/mediaio/RefObject;
.source "RTCVideoFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame$PixelFormat;,
        Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame$BufferType;
    }
.end annotation


# instance fields
.field public buffer:Ljava/nio/ByteBuffer;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public buffer_type:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public color_space:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public cropBottom:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public cropLeft:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public cropRight:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public cropTop:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public eglContext11:Ljavax/microedition/khronos/egl/EGLContext;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public eglContext14:Landroid/opengl/EGLContext;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public extend_data:Ljava/nio/ByteBuffer;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public format:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public glTarget:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public height:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private planes_:[Ljava/nio/ByteBuffer;

.field public rotation:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public stride:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private strides_:[I

.field public supplementary_info:Ljava/nio/ByteBuffer;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public textureId:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public timestamp:J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public transform:[F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private width_:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    return-void
.end method

.method public constructor <init>(II[FLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIJLjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p11}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 p11, 0x0

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    const/4 p11, 0x0

    iput-object p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iput p7, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    const/4 p6, 0x1

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    iput p2, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput p8, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput-wide p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-object p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object p5, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iput p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->textureId:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIJILjava/lang/Runnable;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0, p11}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 p11, 0x0

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iput p5, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput p7, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput-wide p8, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object p3, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIJLjava/lang/Runnable;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0, p10}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 p10, 0x0

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iput p5, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iput p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    const/4 p4, 0x1

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput p7, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->color_space:I

    iput-wide p8, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object p3, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIJLjava/lang/Runnable;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0, p9}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 p9, 0x0

    iput p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iput p5, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iput p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    const/4 p4, 0x1

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput-wide p7, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object p3, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>([Ljava/nio/ByteBuffer;[IIIIIJLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p11}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    const/4 p11, 0x0

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    const/4 p11, 0x0

    iput-object p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    const/4 p11, 0x2

    iput p11, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->planes_:[Ljava/nio/ByteBuffer;

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->strides_:[I

    iput p3, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iput p4, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iput p5, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput p6, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput-wide p7, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-object p9, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object p10, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static createI420Frame(Ljava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIIIJLjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
    .locals 14

    const/4 v0, 0x3

    new-array v2, v0, [Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    aput-object p0, v2, v1

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const/4 v4, 0x2

    aput-object p4, v2, v4

    new-array v0, v0, [I

    aput p1, v0, v1

    aput p3, v0, v3

    aput p5, v0, v4

    new-instance v13, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;

    const/4 v6, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, v13

    move-object v3, v0

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v7, p8

    move-wide/from16 v8, p9

    move-object/from16 v12, p11

    invoke-direct/range {v1 .. v12}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;-><init>([Ljava/nio/ByteBuffer;[IIIIIJLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/lang/Runnable;)V

    return-object v13
.end method

.method public static createTextureFrame(IIIIIJ[FLjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
    .locals 13

    move v2, p0

    const/16 v0, 0xa

    if-eq v2, v0, :cond_0

    const/16 v0, 0xb

    if-eq v2, v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v12, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v12

    move v1, p1

    move v2, p0

    move-object/from16 v3, p7

    move v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move-wide/from16 v9, p5

    move-object/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;-><init>(II[FLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIJLjava/lang/Runnable;)V

    return-object v12
.end method

.method public static shallowCopy(Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;)Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
    .locals 3

    new-instance v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;-><init>()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext11:Ljavax/microedition/khronos/egl/EGLContext;

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->glTarget:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->glTarget:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    iget v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->textureId:I

    iput v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->textureId:I

    iget-wide v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iput-wide v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->planes_:[Ljava/nio/ByteBuffer;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->planes_:[Ljava/nio/ByteBuffer;

    iget-object p0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->strides_:[I

    iput-object p0, v0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->strides_:[I

    return-object v0
.end method


# virtual methods
.method public getColorspace()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->color_space:I

    return v0
.end method

.method public getCropBottom()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropBottom:I

    return v0
.end method

.method public getCropLeft()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropLeft:I

    return v0
.end method

.method public getCropRight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropRight:I

    return v0
.end method

.method public getCropTop()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->cropTop:I

    return v0
.end method

.method public getEglContext()Landroid/opengl/EGLContext;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->eglContext14:Landroid/opengl/EGLContext;

    return-object v0
.end method

.method public getExtendData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->extend_data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getGlTextureId()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->textureId:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->height:I

    return v0
.end method

.method public getPixelFormat()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->format:I

    return v0
.end method

.method public getPlane(I)Ljava/nio/ByteBuffer;
    .locals 1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->getPlaneCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    if-nez v0, :cond_1

    iget-object p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    return-object p1

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->planes_:[Ljava/nio/ByteBuffer;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getPlaneCount()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->planes_:[Ljava/nio/ByteBuffer;

    array-length v0, v0

    return v0
.end method

.method public getPlaneStride(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->getPlaneCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->buffer_type:I

    if-nez v0, :cond_1

    iget p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->stride:I

    return p1

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->strides_:[I

    aget p1, v0, p1

    return p1
.end method

.method public getRotation()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    return v0
.end method

.method public getSupplementaryInfo()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->supplementary_info:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    return-wide v0
.end method

.method public getTransform()[F
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->transform:[F

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->width_:I

    return v0
.end method

.method public setColorspace(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->color_space:I

    return-void
.end method

.method public setRotation(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->rotation:I

    return-void
.end method

.method public setTimestamp(J)V
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;->timestamp:J

    return-void
.end method
