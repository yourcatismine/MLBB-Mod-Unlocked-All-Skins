.class public Lcom/ss/bytertc/engine/SysStats;
.super Ljava/lang/Object;
.source "SysStats.java"


# instance fields
.field public cpu_app_usage:D

.field public cpu_cores:I

.field public cpu_total_usage:D

.field public free_memory:J

.field public full_memory:J

.field public memory_ratio:D

.field public memory_usage:D

.field public total_memory_ratio:D

.field public total_memory_usage:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IDDDJJJDD)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    iput v1, v0, Lcom/ss/bytertc/engine/SysStats;->cpu_cores:I

    move-wide v1, p2

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->cpu_app_usage:D

    move-wide v1, p4

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->cpu_total_usage:D

    move-wide v1, p6

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->memory_usage:D

    move-wide v1, p8

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->full_memory:J

    move-wide v1, p10

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->total_memory_usage:J

    move-wide v1, p12

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->free_memory:J

    move-wide/from16 v1, p14

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->memory_ratio:D

    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/ss/bytertc/engine/SysStats;->total_memory_ratio:D

    return-void
.end method

.method private static create(IDDDJJJDD)Lcom/ss/bytertc/engine/SysStats;
    .locals 19

    move/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move-wide/from16 v14, p13

    move-wide/from16 v16, p15

    new-instance v18, Lcom/ss/bytertc/engine/SysStats;

    move-object/from16 v0, v18

    invoke-direct/range {v0 .. v17}, Lcom/ss/bytertc/engine/SysStats;-><init>(IDDDJJJDD)V

    return-object v18
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SysStats{cpu_cores="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/SysStats;->cpu_cores:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\' cpu_app_usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->cpu_app_usage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "\', cpu_total_usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->cpu_total_usage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", memory_usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->memory_usage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "full_memory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->full_memory:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\'total_memory_usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->total_memory_usage:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\'free_memory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->free_memory:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\'memory_ratio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->memory_ratio:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "\'total_memory_ratio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/SysStats;->total_memory_ratio:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
