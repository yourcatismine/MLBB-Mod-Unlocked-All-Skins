.class public Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;
.super Ljava/lang/Object;
.source "DnsTaskInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;
    }
.end annotation


# instance fields
.field private final mDuration:J

.field private final mNetError:I

.field private final mType:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;


# direct methods
.method public constructor <init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mDuration:J

    iput-object p3, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mType:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    iput p4, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mNetError:I

    return-void
.end method


# virtual methods
.method public getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mDuration:J

    return-wide v0
.end method

.method public getNetError()I
    .locals 1

    iget v0, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mNetError:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;->mType:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    iget v0, v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->mValue:I

    return v0
.end method
