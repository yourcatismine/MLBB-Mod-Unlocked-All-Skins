.class public Lcom/moba/unityplugin/MyAppSetIdImpl;
.super Ljava/lang/Object;
.source "MyAppSetIdImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MyAppSetIdImpl"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static requestId(Landroid/app/Activity;Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/appset/AppSet;->getClient(Landroid/content/Context;)Lcom/google/android/gms/appset/AppSetIdClient;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/gms/appset/AppSetIdClient;->getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    new-instance v0, Lcom/moba/unityplugin/MyAppSetIdImpl$1;

    invoke-direct {v0, p1}, Lcom/moba/unityplugin/MyAppSetIdImpl$1;-><init>(Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v0, Lcom/moba/unityplugin/MyAppSetIdImpl$2;

    invoke-direct {v0, p1}, Lcom/moba/unityplugin/MyAppSetIdImpl$2;-><init>(Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;->onFail(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
