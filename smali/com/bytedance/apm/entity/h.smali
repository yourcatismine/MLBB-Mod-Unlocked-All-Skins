.class public Lcom/bytedance/apm/entity/h;
.super Lcom/bytedance/apm/entity/k;
.source "ReportTrafficEntity.java"


# instance fields
.field private a:J


# direct methods
.method public constructor <init>(JIIIJJJ)V
    .locals 10

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJJ)V

    move-wide/from16 v1, p8

    iput-wide v1, v0, Lcom/bytedance/apm/entity/h;->a:J

    return-void
.end method


# virtual methods
.method public getEndTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/h;->a:J

    return-wide v0
.end method

.method public getStartTime()J
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/h;->getTime()J

    move-result-wide v0

    return-wide v0
.end method
