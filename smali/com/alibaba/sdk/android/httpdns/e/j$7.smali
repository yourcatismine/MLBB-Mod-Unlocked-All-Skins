.class Lcom/alibaba/sdk/android/httpdns/e/j$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/e/j;->setCachedIPEnabled(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/e/j;

.field final synthetic g:Z


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/e/j;Z)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/j$7;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    iput-boolean p2, p0, Lcom/alibaba/sdk/android/httpdns/e/j$7;->g:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/j$7;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/e/j$7;->g:Z

    invoke-static {v0, v1}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Lcom/alibaba/sdk/android/httpdns/e/j;Z)V

    return-void
.end method
