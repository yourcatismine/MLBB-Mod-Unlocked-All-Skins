.class Lcom/moba/unityplugin/MyAppSetIdImpl$2;
.super Ljava/lang/Object;
.source "MyAppSetIdImpl.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MyAppSetIdImpl;->requestId(Landroid/app/Activity;Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$taskListener:Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MyAppSetIdImpl$2;->val$taskListener:Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/MyAppSetIdImpl$2;->val$taskListener:Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;->onFail(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
