.class public Lcom/bytedance/framwork/core/monitor/internal/a;
.super Ljava/lang/Exception;
.source "HttpResponseException.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public message:Ljava/lang/String;

.field public statusCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    iput p1, p0, Lcom/bytedance/framwork/core/monitor/internal/a;->statusCode:I

    iput-object p2, p0, Lcom/bytedance/framwork/core/monitor/internal/a;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/monitor/internal/a;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/framwork/core/monitor/internal/a;->statusCode:I

    return v0
.end method
