.class Lcom/moba/unityplugin/InAppUpdateProxy$6;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;->completeUpdate(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$6;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "Unknown Error"

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateProxy;->-$$Nest$sfgetmDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "completeUpdate, onFailure: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InAppUpdateProxy"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateProxy$6;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;->onFailure(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
