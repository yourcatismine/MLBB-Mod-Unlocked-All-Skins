.class public Lcom/bytedance/crash/upload/o;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/upload/o$a;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:Z

.field private e:[B


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/crash/upload/o$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/o;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/o;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o;->a:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/o;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/o;->c:Z

    return p1
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/o;[B)[B
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o;->e:[B

    return-object p1
.end method

.method static synthetic b(Lcom/bytedance/crash/upload/o;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o;->b:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic b(Lcom/bytedance/crash/upload/o;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/o;->d:Z

    return p1
.end method


# virtual methods
.method public enableGzip()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/o;->c:Z

    return v0
.end method

.method public encrypt()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/o;->d:Z

    return v0
.end method

.method public method()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/o;->b:Ljava/lang/String;

    return-object v0
.end method

.method public postBytes()[B
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/o;->e:[B

    return-object v0
.end method

.method public url()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/o;->a:Ljava/lang/String;

    return-object v0
.end method
