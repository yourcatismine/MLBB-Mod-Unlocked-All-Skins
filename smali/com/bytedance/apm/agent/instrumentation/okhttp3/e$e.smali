.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;
.super Ljava/lang/Object;
.source "OkHttpRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

.field public code:I

.field public network_accessed:Z

.field public received_bytes:J

.field public sent_bytes:J

.field public via_Proxy:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
