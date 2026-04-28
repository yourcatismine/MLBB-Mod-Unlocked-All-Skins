.class public Lcom/bytedance/apm/entity/i;
.super Ljava/lang/Object;
.source "TraceTimeEntity.java"


# instance fields
.field public endTimestamp:J

.field public startTimestamp:J

.field public threadName:Ljava/lang/String;


# direct methods
.method public constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/i;->startTimestamp:J

    return-void
.end method


# virtual methods
.method public appendEndTimeAndThread(JLjava/lang/String;)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/i;->endTimestamp:J

    iput-object p3, p0, Lcom/bytedance/apm/entity/i;->threadName:Ljava/lang/String;

    return-void
.end method
