.class Lcom/alibaba/sdk/android/httpdns/b/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/httpdns/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/b/a;

.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/b/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->a:Lcom/alibaba/sdk/android/httpdns/b/a;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->a:Lcom/alibaba/sdk/android/httpdns/b/a;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/b/a;->a(Lcom/alibaba/sdk/android/httpdns/b/a;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "httpdns_config_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/d/d;->getAccountId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/b/a$a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()[Lcom/alibaba/sdk/android/httpdns/b/d;

    move-result-object v2

    :goto_0
    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v3, v2, v1

    invoke-interface {v3, v0}, Lcom/alibaba/sdk/android/httpdns/b/d;->a(Landroid/content/SharedPreferences$Editor;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
