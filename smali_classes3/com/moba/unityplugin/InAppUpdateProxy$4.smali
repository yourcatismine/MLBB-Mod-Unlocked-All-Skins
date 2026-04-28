.class Lcom/moba/unityplugin/InAppUpdateProxy$4;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;->completeUpdate(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Ljava/lang/Void;",
        ">;"
    }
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

    iput-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$4;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/tasks/Task<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateProxy;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "InAppUpdateProxy"

    const-string v0, "completeUpdate, onComplete"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$4;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;->onComplete()V

    :cond_1
    return-void
.end method
