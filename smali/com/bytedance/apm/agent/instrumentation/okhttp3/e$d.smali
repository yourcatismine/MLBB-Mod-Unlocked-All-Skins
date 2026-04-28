.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;
.super Ljava/lang/Object;
.source "OkHttpRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public is_main_process:Z

.field public libcore:Ljava/lang/String;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "okhttp"

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->libcore:Ljava/lang/String;

    invoke-static {}, Lokhttp3/internal/Version;->userAgent()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->version:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->is_main_process:Z

    return-void
.end method
