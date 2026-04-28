.class public Lcom/alibaba/sdk/android/httpdns/f/b;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/StringBuilder;

.field private static b:Lcom/alibaba/sdk/android/httpdns/f/a;

.field private static h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private c:Ljava/lang/String;

.field private i:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/f/a;

    invoke-direct {v0}, Lcom/alibaba/sdk/android/httpdns/f/a;-><init>()V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/f/b;->b:Lcom/alibaba/sdk/android/httpdns/f/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/f/b;->a:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/f/b;->h:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/f/b;->i:Z

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/f/b;->c:Ljava/lang/String;

    return-void
.end method

.method public static a()Lcom/alibaba/sdk/android/httpdns/f/b;
    .locals 2

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/f/b;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/f/b;->a:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/alibaba/sdk/android/httpdns/f/b;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/f/b;
    .locals 1

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/f/b;

    invoke-direct {v0, p0}, Lcom/alibaba/sdk/android/httpdns/f/b;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
