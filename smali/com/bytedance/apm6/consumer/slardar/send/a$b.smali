.class Lcom/bytedance/apm6/consumer/slardar/send/a$b;
.super Ljava/lang/Object;
.source "DiskFileHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/send/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# static fields
.field private static final c:Ljava/lang/String; = "_"


# instance fields
.field private a:I

.field private b:J


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->a:I

    iput-wide p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->b:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/send/a$b;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->a:I

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm6/consumer/slardar/send/a$b;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->b:J

    return-wide v0
.end method

.method public static parse(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/send/a$b;
    .locals 4

    :try_start_0
    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/apm6/consumer/slardar/send/a$b;-><init>(IJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method a(IJ)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->a:I

    iput-wide p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->b:J

    return-void
.end method

.method public getRetryCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->a:I

    return v0
.end method

.method public getString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/a$b;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
