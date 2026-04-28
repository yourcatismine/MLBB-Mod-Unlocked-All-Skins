.class public Lcom/bytedance/article/common/monitor/file/a;
.super Ljava/lang/Object;
.source "FileUpload.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLimitFileSize()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-wide/32 v0, 0x3aca000

    return-wide v0
.end method


# virtual methods
.method public getFileUploadConfigCallbackByType(Ljava/lang/String;)Lcom/bytedance/article/common/monitor/file/d;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method
