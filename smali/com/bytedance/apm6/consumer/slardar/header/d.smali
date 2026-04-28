.class public Lcom/bytedance/apm6/consumer/slardar/header/d;
.super Ljava/lang/Object;
.source "HeaderUtils.java"


# static fields
.field private static a:J = -0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(J)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    return-wide v0

    :cond_0
    const/16 v0, 0x10

    shr-long/2addr p0, v0

    return-wide p0
.end method

.method public static deserialize([B)Lcom/bytedance/apm6/consumer/slardar/header/a;
    .locals 5

    const-string v0, "config_time"

    :try_start_0
    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/header/a;

    invoke-direct {v1}, Lcom/bytedance/apm6/consumer/slardar/header/a;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p0}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p0, "version_code"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->n(Ljava/lang/String;)V

    const-string/jumbo p0, "version_name"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->o(Ljava/lang/String;)V

    const-string p0, "manifest_version_code"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->m(Ljava/lang/String;)V

    const-string p0, "update_version_code"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->k(Ljava/lang/String;)V

    const-string p0, "app_version"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->l(Ljava/lang/String;)V

    const-string p0, "os"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(Ljava/lang/String;)V

    const-string p0, "device_platform"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(Ljava/lang/String;)V

    const-string p0, "os_version"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->c(Ljava/lang/String;)V

    const-string p0, "os_api"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(I)V

    const-string p0, "device_model"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d(Ljava/lang/String;)V

    const-string p0, "device_brand"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->e(Ljava/lang/String;)V

    const-string p0, "device_manufacturer"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->f(Ljava/lang/String;)V

    const-string p0, "process_name"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->g(Ljava/lang/String;)V

    const-string p0, "sid"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(J)V

    const-string p0, "rom_version"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->h(Ljava/lang/String;)V

    const-string p0, "package"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->q(Ljava/lang/String;)V

    const-string p0, "monitor_version"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->r(Ljava/lang/String;)V

    const-string p0, "channel"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->j(Ljava/lang/String;)V

    const-string p0, "aid"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(I)V

    const-string p0, "device_id"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->i(Ljava/lang/String;)V

    const-string p0, "phone_startup_time"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/header/a;->c(J)V

    const-string p0, "release_build"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->p(Ljava/lang/String;)V

    const-string p0, "uid"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b(J)V

    const-string/jumbo p0, "verify_info"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->s(Ljava/lang/String;)V

    const-string p0, "current_update_version_code"

    invoke-static {v2, p0}, Lcom/bytedance/apm6/util/f;->removeString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->t(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/f;->removeInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    int-to-long v3, p0

    invoke-virtual {v1, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_0
    :try_start_1
    new-instance p0, Lorg/json/JSONObject;

    const-string v0, "filters"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    invoke-virtual {v1, v2}, Lcom/bytedance/apm6/consumer/slardar/header/a;->setStableExtra(Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-object v1

    :catch_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getUniqueHeaderId()J
    .locals 5

    sget-wide v0, Lcom/bytedance/apm6/consumer/slardar/header/d;->a:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getStartId()J

    move-result-wide v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    const/16 v3, 0x10

    shl-long/2addr v0, v3

    int-to-long v2, v2

    or-long/2addr v0, v2

    sput-wide v0, Lcom/bytedance/apm6/consumer/slardar/header/d;->a:J

    :cond_0
    sget-wide v0, Lcom/bytedance/apm6/consumer/slardar/header/d;->a:J

    return-wide v0
.end method

.method public static serialize(Lcom/bytedance/apm6/consumer/slardar/header/a;)Lorg/json/JSONObject;
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getStableExtra()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getStableExtra()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getDynamicExtra()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getDynamicExtra()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/apm6/util/f;->copyJson2(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    :cond_2
    const-string/jumbo v2, "version_code"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "version_name"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "manifest_version_code"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "update_version_code"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "app_version"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "os"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->j()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "device_platform"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->k()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "os_version"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->l()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "os_api"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->m()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "device_model"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "device_brand"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->o()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "device_manufacturer"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->p()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "process_name"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->q()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "sid"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->r()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "rom_version"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->s()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "package"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->t()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "monitor_version"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->u()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "channel"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "aid"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->a()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "device_id"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string v2, "uid"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->v()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "phone_startup_time"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->w()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "release_build"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->A()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_4

    const-string v2, "config_time"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->A()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->x()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string/jumbo v2, "verify_info"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->x()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    const-string v2, "current_update_version_code"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->z()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getNtpTime()J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-eqz v6, :cond_6

    const-string v2, "ntp_time"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getNtpTime()J

    move-result-wide v6

    invoke-virtual {v1, v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getNtpOffset()J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-eqz v6, :cond_7

    const-string v2, "ntp_offset"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->getNtpOffset()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_7
    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->y()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_8

    const-string v2, "filters"

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/header/a;->y()Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_8
    return-object v1

    :catch_0
    return-object v0
.end method
