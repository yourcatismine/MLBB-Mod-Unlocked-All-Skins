.class public Lcom/alibaba/sdk/android/httpdns/h/b;
.super Ljava/lang/Object;


# instance fields
.field private m:Ljava/lang/String;

.field private port:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/b;->m:Ljava/lang/String;

    iput p2, p0, Lcom/alibaba/sdk/android/httpdns/h/b;->port:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)I
    .locals 1

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/h/b;->port:I

    invoke-static {v0, p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(ILjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/b;->m:Ljava/lang/String;

    return-object v0
.end method
