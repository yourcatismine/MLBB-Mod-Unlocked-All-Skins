.class public Lcom/bytedance/services/apm/api/d;
.super Ljava/lang/Object;
.source "HttpResponse.java"


# instance fields
.field private a:I

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:[B


# direct methods
.method public constructor <init>(ILjava/util/Map;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/services/apm/api/d;->a:I

    iput-object p2, p0, Lcom/bytedance/services/apm/api/d;->b:Ljava/util/Map;

    iput-object p3, p0, Lcom/bytedance/services/apm/api/d;->c:[B

    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/services/apm/api/d;->a:I

    iput-object p2, p0, Lcom/bytedance/services/apm/api/d;->c:[B

    return-void
.end method


# virtual methods
.method public getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/services/apm/api/d;->b:Ljava/util/Map;

    return-object v0
.end method

.method public getResponseBytes()[B
    .locals 1

    iget-object v0, p0, Lcom/bytedance/services/apm/api/d;->c:[B

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/services/apm/api/d;->a:I

    return v0
.end method
