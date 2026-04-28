.class Lcom/moba/unityplugin/MyAppSetIdImpl$1;
.super Ljava/lang/Object;
.source "MyAppSetIdImpl.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MyAppSetIdImpl;->requestId(Landroid/app/Activity;Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Lcom/google/android/gms/appset/AppSetIdInfo;",
        ">;"
    }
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

    iput-object p1, p0, Lcom/moba/unityplugin/MyAppSetIdImpl$1;->val$taskListener:Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/appset/AppSetIdInfo;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/google/android/gms/appset/AppSetIdInfo;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/MyAppSetIdImpl$1;->val$taskListener:Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;->onSuccess(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/google/android/gms/appset/AppSetIdInfo;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MyAppSetIdImpl$1;->onSuccess(Lcom/google/android/gms/appset/AppSetIdInfo;)V

    return-void
.end method
