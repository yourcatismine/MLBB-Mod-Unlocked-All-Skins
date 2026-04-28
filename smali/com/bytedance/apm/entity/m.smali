.class public Lcom/bytedance/apm/entity/m;
.super Ljava/lang/Object;
.source "UploadLogLegacyCommand.java"


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public endTime:J

.field public startTime:J


# direct methods
.method public constructor <init>(JJLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/m;->startTime:J

    iput-wide p3, p0, Lcom/bytedance/apm/entity/m;->endTime:J

    iput-object p5, p0, Lcom/bytedance/apm/entity/m;->a:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getUploadTypeList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/entity/m;->a:Ljava/util/List;

    return-object v0
.end method
