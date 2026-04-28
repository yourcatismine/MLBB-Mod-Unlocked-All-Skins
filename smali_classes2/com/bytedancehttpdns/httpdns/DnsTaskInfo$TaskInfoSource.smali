.class public final enum Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;
.super Ljava/lang/Enum;
.source "DnsTaskInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TaskInfoSource"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

.field public static final enum HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

.field public static final enum LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;


# instance fields
.field final mValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    const-string v1, "HTTPDNS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    const-string v3, "LOCALDNS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->mValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;
    .locals 1

    const-class v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    return-object p0
.end method

.method public static values()[Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    invoke-virtual {v0}, [Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    return-object v0
.end method
