.class public Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;
.super Ljava/lang/Object;
.source "RTCFaceDetectionObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCFaceDetectionObserver"


# instance fields
.field private mRtcEngineImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method OnExpressionDetectResult(II[Lcom/ss/bytertc/engine/InternalExpressDetectInfo;)V
    .locals 18

    move/from16 v0, p2

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-virtual {v2}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getFaceDetectionObserver()Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    new-instance v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;

    invoke-direct {v3}, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;-><init>()V

    move/from16 v4, p1

    iput v4, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectResult:I

    iget v4, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectResult:I

    const/4 v5, 0x0

    if-nez v4, :cond_3

    if-eqz p3, :cond_2

    if-lez v0, :cond_2

    new-array v4, v0, [Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    iput-object v4, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectInfo:[Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    iput v0, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->faceCount:I

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_4

    aget-object v5, p3, v4

    iget-object v6, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectInfo:[Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    new-instance v17, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    iget v8, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->age:F

    iget v9, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->boyProb:F

    iget v10, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->attractive:F

    iget v11, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->happyScore:F

    iget v12, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->sadScore:F

    iget v13, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->angryScore:F

    iget v14, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->surpriseScore:F

    iget v15, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->arousal:F

    iget v5, v5, Lcom/ss/bytertc/engine/InternalExpressDetectInfo;->valence:F

    move-object/from16 v7, v17

    move/from16 v16, v5

    invoke-direct/range {v7 .. v16}, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;-><init>(FFFFFFFFF)V

    aput-object v17, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    iput-object v5, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectInfo:[Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    goto :goto_1

    :cond_3
    iput-object v5, v3, Lcom/ss/bytertc/engine/video/ExpressionDetectResult;->detectInfo:[Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;

    :cond_4
    :goto_1
    invoke-interface {v2, v3}, Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;->onExpressionDetectResult(Lcom/ss/bytertc/engine/video/ExpressionDetectResult;)V

    return-void
.end method

.method OnFaceDetectResult(IIII[Lcom/ss/bytertc/engine/InternalRectangle;)V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getFaceDetectionObserver()Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;

    invoke-direct {v1}, Lcom/ss/bytertc/engine/video/FaceDetectionResult;-><init>()V

    iput p1, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->detectResult:I

    iget p1, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->detectResult:I

    const/4 v2, 0x0

    if-nez p1, :cond_3

    iput p2, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->imageWidth:I

    iput p3, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->imageHeight:I

    if-eqz p5, :cond_2

    array-length p1, p5

    if-lez p1, :cond_2

    array-length p1, p5

    new-array p1, p1, [Lcom/ss/bytertc/engine/video/Rectangle;

    iput-object p1, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->faces:[Lcom/ss/bytertc/engine/video/Rectangle;

    const/4 p1, 0x0

    :goto_0
    if-ge p1, p4, :cond_4

    iget-object p2, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->faces:[Lcom/ss/bytertc/engine/video/Rectangle;

    new-instance p3, Lcom/ss/bytertc/engine/video/Rectangle;

    aget-object v2, p5, p1

    iget v2, v2, Lcom/ss/bytertc/engine/InternalRectangle;->x:I

    aget-object v3, p5, p1

    iget v3, v3, Lcom/ss/bytertc/engine/InternalRectangle;->y:I

    aget-object v4, p5, p1

    iget v4, v4, Lcom/ss/bytertc/engine/InternalRectangle;->width:I

    aget-object v5, p5, p1

    iget v5, v5, Lcom/ss/bytertc/engine/InternalRectangle;->height:I

    invoke-direct {p3, v2, v3, v4, v5}, Lcom/ss/bytertc/engine/video/Rectangle;-><init>(IIII)V

    aput-object p3, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    iput-object v2, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->faces:[Lcom/ss/bytertc/engine/video/Rectangle;

    goto :goto_1

    :cond_3
    iput p2, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->imageWidth:I

    iput p3, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->imageHeight:I

    iput-object v2, v1, Lcom/ss/bytertc/engine/video/FaceDetectionResult;->faces:[Lcom/ss/bytertc/engine/video/Rectangle;

    :cond_4
    :goto_1
    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;->onFaceDetectResult(Lcom/ss/bytertc/engine/video/FaceDetectionResult;)V

    return-void
.end method
