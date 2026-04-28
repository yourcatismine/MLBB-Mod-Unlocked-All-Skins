.class public Lcom/bytedance/apm/entity/l;
.super Ljava/lang/Object;
.source "UploadInfo.java"


# static fields
.field public static final DEFAULT_SEND_DURATION:J = 0x927c0L


# instance fields
.field public mKey:Ljava/lang/String;

.field public mLastSendTime:J

.field public mUploading:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/entity/l;->mKey:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm/entity/l;->mLastSendTime:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/l;->mUploading:Z

    return-void
.end method


# virtual methods
.method public setUploading(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/l;->mUploading:Z

    return-void
.end method
