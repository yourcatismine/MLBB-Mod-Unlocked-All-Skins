.class final Lcom/bytedance/monitor/collector/q$1;
.super Ljava/lang/Object;
.source "SamplingStackUtil.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/q;->getStackKey(Ljava/util/List;J)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/monitor/collector/q$a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/bytedance/monitor/collector/q$a;Lcom/bytedance/monitor/collector/q$a;)I
    .locals 6

    iget v0, p2, Lcom/bytedance/monitor/collector/q$a;->b:I

    add-int/lit8 v0, v0, 0x1

    int-to-long v0, v0

    iget-wide v2, p2, Lcom/bytedance/monitor/collector/q$a;->e:J

    iget-wide v4, p2, Lcom/bytedance/monitor/collector/q$a;->d:J

    sub-long/2addr v2, v4

    mul-long v0, v0, v2

    iget p2, p1, Lcom/bytedance/monitor/collector/q$a;->b:I

    add-int/lit8 p2, p2, 0x1

    int-to-long v2, p2

    iget-wide v4, p1, Lcom/bytedance/monitor/collector/q$a;->e:J

    iget-wide p1, p1, Lcom/bytedance/monitor/collector/q$a;->d:J

    sub-long/2addr v4, p1

    mul-long v2, v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/monitor/collector/q$a;

    check-cast p2, Lcom/bytedance/monitor/collector/q$a;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/monitor/collector/q$1;->compare(Lcom/bytedance/monitor/collector/q$a;Lcom/bytedance/monitor/collector/q$a;)I

    move-result p1

    return p1
.end method
