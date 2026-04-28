.class public Lcom/bytedance/apm6/consumer/slardar/weedout/a;
.super Ljava/lang/Object;
.source "WeedOutItem.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:J

.field private c:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->b:J

    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->a:Ljava/lang/String;

    return-void
.end method

.method b(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->c:J

    return-void
.end method

.method public getAfterSize()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->c:J

    return-wide v0
.end method

.method public getBeforeSize()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->b:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/a;->a:Ljava/lang/String;

    return-object v0
.end method
