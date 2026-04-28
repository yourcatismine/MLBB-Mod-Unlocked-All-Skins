.class Lcom/ss/android/deviceregister/core/cache/internal/b$1;
.super Ljava/lang/Object;
.source "CacheHelper.java"

# interfaces
.implements Lcom/ss/android/deviceregister/core/cache/internal/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/core/cache/internal/b;->loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/ss/android/deviceregister/core/cache/internal/b$a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/deviceregister/core/cache/internal/b;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/cache/internal/b;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->a:Lcom/ss/android/deviceregister/core/cache/internal/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic checkValid(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->checkValid(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public checkValid(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public bridge synthetic getCache()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->getCache()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCache()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->a:Lcom/ss/android/deviceregister/core/cache/internal/b;

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Lcom/ss/android/deviceregister/core/cache/internal/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic isValueEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->isValueEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isValueEqual(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/common/utility/o;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic load(Ljava/lang/Object;Ljava/lang/Object;Lcom/ss/android/deviceregister/core/cache/internal/b;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->load(Ljava/lang/String;Ljava/lang/String;Lcom/ss/android/deviceregister/core/cache/internal/b;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public load(Ljava/lang/String;Ljava/lang/String;Lcom/ss/android/deviceregister/core/cache/internal/b;)Ljava/lang/String;
    .locals 0

    if-nez p3, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p3, p1, p2}, Lcom/ss/android/deviceregister/core/cache/internal/b;->loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic restoreCache(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->restoreCache(Ljava/lang/String;)V

    return-void
.end method

.method public restoreCache(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/b$1;->a:Lcom/ss/android/deviceregister/core/cache/internal/b;

    const-string v1, "device_id"

    invoke-virtual {v0, v1, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
