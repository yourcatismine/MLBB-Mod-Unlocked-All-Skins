.class final Lcom/alibaba/sdk/android/httpdns/i/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/httpdns/i/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/alibaba/sdk/android/httpdns/i/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/i/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/alibaba/sdk/android/httpdns/i/a;-><init>(Lcom/alibaba/sdk/android/httpdns/i/a$1;)V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/i/a$a;->a:Lcom/alibaba/sdk/android/httpdns/i/a;

    return-void
.end method

.method static synthetic b()Lcom/alibaba/sdk/android/httpdns/i/a;
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/i/a$a;->a:Lcom/alibaba/sdk/android/httpdns/i/a;

    return-object v0
.end method
