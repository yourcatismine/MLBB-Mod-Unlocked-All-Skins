.class public Lcom/bytedance/crash/upload/o$a;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:Z

.field private e:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/crash/upload/o;
    .locals 2

    new-instance v0, Lcom/bytedance/crash/upload/o;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/o;-><init>(Lcom/bytedance/crash/upload/o$1;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/o$a;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/o;->a(Lcom/bytedance/crash/upload/o;Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/crash/upload/o$a;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/o;->b(Lcom/bytedance/crash/upload/o;Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v1, p0, Lcom/bytedance/crash/upload/o$a;->c:Z

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/o;->a(Lcom/bytedance/crash/upload/o;Z)Z

    iget-boolean v1, p0, Lcom/bytedance/crash/upload/o$a;->d:Z

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/o;->b(Lcom/bytedance/crash/upload/o;Z)Z

    iget-object v1, p0, Lcom/bytedance/crash/upload/o$a;->e:[B

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/o;->a(Lcom/bytedance/crash/upload/o;[B)[B

    return-object v0
.end method

.method public enableGzip(Z)Lcom/bytedance/crash/upload/o$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/o$a;->c:Z

    return-object p0
.end method

.method public encrypt(Z)Lcom/bytedance/crash/upload/o$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/o$a;->d:Z

    return-object p0
.end method

.method public method(Ljava/lang/String;)Lcom/bytedance/crash/upload/o$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o$a;->b:Ljava/lang/String;

    return-object p0
.end method

.method public postBytes([B)Lcom/bytedance/crash/upload/o$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o$a;->e:[B

    return-object p0
.end method

.method public url(Ljava/lang/String;)Lcom/bytedance/crash/upload/o$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/o$a;->a:Ljava/lang/String;

    return-object p0
.end method
