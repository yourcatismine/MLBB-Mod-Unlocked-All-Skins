.class Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo$1;
.super Lcom/ttnet/gsdk/org/chromium/base/task/BackgroundOnlyAsyncTask;
.source "AndroidDeviceBasicInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo;->initDeviceScorer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ttnet/gsdk/org/chromium/base/task/BackgroundOnlyAsyncTask<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/BackgroundOnlyAsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo$1;->doInBackground()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doInBackground()Ljava/lang/Void;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/CpuUtils;->initialize()V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/GpuUtils;->initialize()Z

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/MemoryUtils;->initialize()Z

    const/4 v0, 0x0

    return-object v0
.end method
