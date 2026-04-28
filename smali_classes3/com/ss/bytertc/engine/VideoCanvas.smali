.class public Lcom/ss/bytertc/engine/VideoCanvas;
.super Ljava/lang/Object;
.source "VideoCanvas.java"


# static fields
.field public static final RENDER_MODE_FIT:I = 0x2

.field public static final RENDER_MODE_Fill:I = 0x3

.field public static final RENDER_MODE_HIDDEN:I = 0x1


# instance fields
.field public background_color:I

.field public isScreen:Z

.field public renderMode:I

.field public renderView:Landroid/view/View;

.field public roomId:Ljava/lang/String;

.field public streamId:Ljava/lang/String;

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/view/SurfaceView;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iput p2, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/ss/bytertc/engine/VideoCanvas;->isScreen:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/SurfaceView;ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iput p2, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iget-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/VideoCanvas;->isScreen:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/TextureView;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iput p2, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/ss/bytertc/engine/VideoCanvas;->isScreen:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/TextureView;ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iput p2, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    const-string p1, ""

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/VideoCanvas;->isScreen:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoCanvas{, textureView="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", renderMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", roomId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->roomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", uid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', isScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/VideoCanvas;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
