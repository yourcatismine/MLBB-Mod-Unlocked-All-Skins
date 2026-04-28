.class final Lcom/bytedance/apm6/consumer/slardar/send/d$b;
.super Ljava/lang/Object;
.source "LogSender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/send/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field a:[B

.field b:I

.field c:J


# direct methods
.method constructor <init>([BIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->a:[B

    iput p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->b:I

    iput-wide p3, p0, Lcom/bytedance/apm6/consumer/slardar/send/d$b;->c:J

    return-void
.end method
