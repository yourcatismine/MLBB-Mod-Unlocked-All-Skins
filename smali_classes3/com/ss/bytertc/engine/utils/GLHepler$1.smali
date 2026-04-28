.class Lcom/ss/bytertc/engine/utils/GLHepler$1;
.super Ljava/lang/Object;
.source "GLHepler.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/GLHepler;->create(Ljava/lang/String;Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/utils/GLHepler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/ss/bytertc/engine/utils/GLHepler;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$eglContext:Landroid/opengl/EGLContext;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$threadName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/opengl/EGLContext;Landroid/os/Handler;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$eglContext:Landroid/opengl/EGLContext;

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$threadName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/ss/bytertc/engine/utils/GLHepler;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/ss/bytertc/engine/utils/GLHepler;

    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$eglContext:Landroid/opengl/EGLContext;

    iget-object v3, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$handler:Landroid/os/Handler;

    invoke-direct {v1, v2, v3, v0}, Lcom/ss/bytertc/engine/utils/GLHepler;-><init>(Landroid/opengl/EGLContext;Landroid/os/Handler;Lcom/ss/bytertc/engine/utils/GLHepler$1;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/ss/bytertc/engine/utils/GLHepler$1;->val$threadName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " create failure"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TextureHelper"

    invoke-static {v3, v2, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/GLHepler$1;->call()Lcom/ss/bytertc/engine/utils/GLHepler;

    move-result-object v0

    return-object v0
.end method
