.class Lcom/moba/unityplugin/device/Util$1;
.super Landroid/os/AsyncTask;
.source "Util.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/device/Util;->getGoogleAdId(Landroid/content/Context;Lcom/moba/unityplugin/device/OnDeviceIdsRead;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/content/Context;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$onDeviceIdRead:Lcom/moba/unityplugin/device/OnDeviceIdsRead;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/device/OnDeviceIdsRead;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/device/Util$1;->val$onDeviceIdRead:Lcom/moba/unityplugin/device/OnDeviceIdsRead;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/device/Util$1;->doInBackground([Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/moba/unityplugin/device/Util;->getPlayAdId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/device/Util$1;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/device/Util$1;->val$onDeviceIdRead:Lcom/moba/unityplugin/device/OnDeviceIdsRead;

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/device/OnDeviceIdsRead;->onGoogleAdIdRead(Ljava/lang/String;)V

    return-void
.end method
