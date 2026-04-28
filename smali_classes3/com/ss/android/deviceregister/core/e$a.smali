.class Lcom/ss/android/deviceregister/core/e$a;
.super Ljava/lang/Thread;
.source "RegisterServiceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/deviceregister/core/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# static fields
.field private static final c:I = 0x3

.field private static final d:I = 0xa


# instance fields
.field a:I

.field final synthetic b:Lcom/ss/android/deviceregister/core/e;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/e;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    const-string p1, "DeviceRegisterThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ss/android/deviceregister/core/e$a;->a:I

    return-void
.end method

.method private a(Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "app_log_config: "

    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const-string v3, "UTF-8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    iget-object v0, v1, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v0, v5, v6}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;J)J

    invoke-static {}, Lcom/ss/android/deviceregister/core/a;->URL_DEVICE_REGISTER()[Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_a

    array-length v13, v12

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v13, :cond_9

    aget-object v5, v12, v14

    invoke-virtual {v3}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, [B

    invoke-static {v5}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "request url : "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const-string v0, "device_id"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v24, 0x1

    if-nez v0, :cond_2

    const-string v0, "install_id"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v10, 0x1

    :goto_2
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/ss/android/deviceregister/core/e$a;->d()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_4

    const/16 v0, 0x3f

    :try_start_2
    invoke-virtual {v5, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "?"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "&"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    move-object v15, v0

    iget-object v0, v1, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move/from16 v22, v10

    invoke-static/range {v15 .. v23}, Lcom/ss/android/common/applog/NetUtil;->sendEncryptLog(Ljava/lang/String;[BLandroid/content/Context;Z[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catch_0
    :try_start_3
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v6, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v6}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const/4 v7, 0x1

    const-string v8, "application/json; charset=utf-8"

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v6, v3

    invoke-static/range {v5 .. v11}, Lcom/ss/android/common/applog/NetUtil;->doPost(Ljava/lang/String;[BZLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    const/4 v7, 0x1

    const-string v8, "application/json; charset=utf-8"

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v6, v3

    invoke-static/range {v5 .. v11}, Lcom/ss/android/common/applog/NetUtil;->doPost(Ljava/lang/String;[BZLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v0

    :goto_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "device_register response: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ss/android/common/util/b;->v(Ljava/lang/String;)V

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_5

    goto :goto_5

    :cond_5
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v5}, Lcom/ss/android/deviceregister/core/e$a;->a(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_7

    return v24

    :cond_6
    :goto_5
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_resp_error:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    :try_start_4
    sget-object v5, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v6, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v5, v6}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    iget-object v5, v1, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5, v0}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;Ljava/lang/Throwable;)Z

    move-result v5

    if-eqz v5, :cond_8

    :cond_7
    :goto_6
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_0

    :cond_8
    throw v0

    :cond_9
    return v4

    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v2, "url is null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    sget-object v2, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return v4
.end method

.method private a(Lorg/json/JSONObject;)Z
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    iget-object v3, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionCode()I

    move-result v4

    invoke-static {v3, v4}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;I)I

    const-string v3, "new_user"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->c(Z)Z

    iget-object v3, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->o(Lcom/ss/android/deviceregister/core/e;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v5, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5}, Lcom/ss/android/deviceregister/core/e;->f(Lcom/ss/android/deviceregister/core/e;)I

    move-result v5

    const-string v6, "last_config_version"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    iget-object v5, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/ss/android/deviceregister/base/e;->getChannelCompat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "dr_channel"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    iget-object v5, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5}, Lcom/ss/android/deviceregister/core/e;->p(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    iget-object v6, v6, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v6}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "install_id"

    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "device_id"

    invoke-virtual {v1, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v12, ""

    const-string v13, "device_token"

    invoke-virtual {v1, v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v9}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v12

    invoke-static {v10}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v14

    if-nez v12, :cond_2

    if-nez v14, :cond_2

    iget-object v15, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    move-object/from16 v16, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v15, v4, v5}, Lcom/ss/android/deviceregister/core/e;->c(Lcom/ss/android/deviceregister/core/e;J)J

    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->g(Lcom/ss/android/deviceregister/core/e;)J

    move-result-wide v4

    const-string v15, "last_config_time"

    invoke-interface {v3, v15, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    :cond_2
    move-object/from16 v16, v5

    :goto_1
    if-nez v14, :cond_4

    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->p(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v2, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v2, v10}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;Ljava/lang/String;)Ljava/lang/String;

    invoke-static/range {v16 .. v16}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "old_id"

    move-object/from16 v5, v16

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "new_id"

    invoke-virtual {v2, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    const-string v5, "iid_change"

    invoke-virtual {v4, v5, v2}, Lcom/ss/android/deviceregister/core/e;->a(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    :cond_3
    :goto_2
    const/4 v2, 0x1

    :cond_4
    if-nez v12, :cond_5

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v2, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v2, v6, v9}, Lcom/ss/android/deviceregister/core/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_5
    if-eqz v12, :cond_6

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->i()Lcom/ss/android/deviceregister/base/c;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->i()Lcom/ss/android/deviceregister/base/c;

    move-result-object v16

    const-string/jumbo v17, "service_monitor"

    const-string v18, "diderror"

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-interface/range {v16 .. v21}, Lcom/ss/android/deviceregister/base/c;->monitorEvent(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    :cond_6
    if-eqz v2, :cond_7

    :try_start_1
    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5}, Lcom/ss/android/deviceregister/core/e;->p(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->p(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v8, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3, v11, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    nop

    :cond_7
    :goto_3
    invoke-interface {v3, v13, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    if-eqz v2, :cond_8

    iget-object v1, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    iget-object v1, v1, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v1, v9}, Lcom/ss/android/deviceregister/core/cache/a;->updateDeviceId(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->q(Lcom/ss/android/deviceregister/core/e;)V

    :cond_8
    iget-object v1, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    const/4 v2, 0x1

    invoke-static {v1, v2, v7}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;ZZ)V

    iget-object v1, v0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/n;

    move-result-object v1

    if-eqz v1, :cond_9

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/ss/android/deviceregister/core/e$a$1;

    invoke-direct {v2, v0, v9, v10}, Lcom/ss/android/deviceregister/core/e$a$1;-><init>(Lcom/ss/android/deviceregister/core/e$a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_9
    const/4 v1, 0x1

    xor-int/2addr v1, v12

    return v1
.end method

.method private b()Z
    .locals 2

    sget-boolean v0, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e;->getInstallId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->f(Lcom/ss/android/deviceregister/core/e;)I

    move-result v0

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionCode()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private c()J
    .locals 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v2}, Lcom/ss/android/deviceregister/core/e;->f(Lcom/ss/android/deviceregister/core/e;)I

    move-result v2

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionCode()I

    move-result v3

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {}, Lcom/ss/android/deviceregister/core/a;->isInitWithActivity()Z

    move-result v3

    const-wide/16 v5, 0x0

    if-nez v3, :cond_1

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->c()J

    move-result-wide v7

    cmp-long v3, v7, v5

    if-gez v3, :cond_1

    if-eqz v2, :cond_1

    const-wide/32 v7, 0x2932e00

    goto :goto_1

    :cond_1
    const-wide/32 v7, 0x1499700

    :goto_1
    if-eqz v2, :cond_2

    const-wide/32 v2, 0x2bf20

    goto :goto_2

    :cond_2
    const-wide/16 v2, 0x7530

    :goto_2
    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e$a;->e()I

    move-result v9

    int-to-long v9, v9

    cmp-long v11, v9, v5

    if-eqz v11, :cond_3

    const-wide/16 v2, 0xfa0

    mul-long v2, v2, v9

    :cond_3
    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v9}, Lcom/ss/android/deviceregister/core/e;->g(Lcom/ss/android/deviceregister/core/e;)J

    move-result-wide v9

    sub-long v9, v0, v9

    sub-long v9, v7, v9

    iget-object v11, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v11}, Lcom/ss/android/deviceregister/core/e;->h(Lcom/ss/android/deviceregister/core/e;)J

    move-result-wide v11

    sub-long v11, v0, v11

    sub-long/2addr v2, v11

    cmp-long v11, v9, v5

    if-lez v11, :cond_4

    iget-object v11, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v11}, Lcom/ss/android/deviceregister/core/e;->d(Lcom/ss/android/deviceregister/core/e;)Z

    move-result v11

    if-eqz v11, :cond_4

    iget-object v11, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v11, v4}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;I)I

    :cond_4
    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v9}, Lcom/ss/android/deviceregister/core/e;->d(Lcom/ss/android/deviceregister/core/e;)Z

    move-result v9

    if-eqz v9, :cond_5

    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v9}, Lcom/ss/android/deviceregister/core/e;->i(Lcom/ss/android/deviceregister/core/e;)I

    move-result v9

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getRetryCount()I

    move-result v10

    if-ne v9, v10, :cond_5

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v2}, Lcom/ss/android/deviceregister/core/e;->j(Lcom/ss/android/deviceregister/core/e;)V

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v2, v4}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;I)I

    goto :goto_3

    :cond_5
    move-wide v7, v2

    :goto_3
    cmp-long v2, v7, v5

    if-gez v2, :cond_6

    goto :goto_4

    :cond_6
    add-long/2addr v0, v7

    :goto_4
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Retry#next query time : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-wide v7
.end method

.method private d()Z
    .locals 1

    invoke-static {}, Lcom/ss/android/deviceregister/core/a;->isEncrypt()Z

    move-result v0

    return v0
.end method

.method private e()I
    .locals 4

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e;->getInstallId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    iget v3, p0, Lcom/ss/android/deviceregister/core/e$a;->a:I

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    goto :goto_2

    :cond_2
    const/16 v0, 0xa

    :goto_2
    if-le v3, v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :cond_4
    :goto_3
    if-eqz v0, :cond_5

    iget v0, p0, Lcom/ss/android/deviceregister/core/e$a;->a:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ss/android/deviceregister/core/e$a;->a:I

    return v0

    :cond_5
    return v1
.end method


# virtual methods
.method a()V
    .locals 13

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getAppTraitCallback()Lcom/bytedance/bdinstall/intf/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bytedance/bdinstall/intf/a;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->e()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gtz v7, :cond_2

    invoke-static {v1, v2}, Lcom/ss/android/deviceregister/core/e;->a(J)J

    :cond_2
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3, v1, v2}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;J)J

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_3

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->f_no_network:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_3
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/deviceregister/base/e;->getUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v4

    const-string/jumbo v7, "user_agent"

    invoke-virtual {v4, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->l(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "app_track"

    iget-object v7, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v7}, Lcom/ss/android/deviceregister/core/e;->l(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Lorg/json/JSONTokener;

    iget-object v7, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v7}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONTokener;)V

    const-string v4, "req_id"

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getRequestId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v4}, Lcom/ss/android/deviceregister/core/e;->a()Z

    move-result v4

    if-eqz v4, :cond_6

    const-string/jumbo v4, "scene"

    const/4 v7, 0x2

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_6
    const-string v4, "device_platform"

    const-string v7, "android"

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v4, Lcom/ss/android/deviceregister/core/b;

    invoke-direct {v4}, Lcom/ss/android/deviceregister/core/b;-><init>()V

    invoke-virtual {v4, v3}, Lcom/ss/android/deviceregister/core/b;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v4, 0x1

    const/4 v7, 0x0

    :try_start_1
    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->f()Landroid/os/Bundle;

    move-result-object v9

    monitor-enter v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->f()Landroid/os/Bundle;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    monitor-exit v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v8}, Landroid/os/Bundle;->size()I

    move-result v9

    if-lez v9, :cond_8

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v8}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v8, v11}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_7
    const-string v8, "custom"

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_9

    const-string v8, "app_trait"

    invoke-virtual {v3, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    invoke-static {}, Lcom/ss/android/c;->getAppLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/ss/android/c;->getAppRegion()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v9}, Lcom/ss/android/deviceregister/core/e;->a()Z

    move-result v9

    if-nez v9, :cond_e

    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v9}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNewUserMode(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_e

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isTouristMode()Z

    move-result v9

    if-nez v9, :cond_e

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getGaidTimeOut()J

    move-result-wide v9

    cmp-long v11, v9, v5

    if-eqz v11, :cond_a

    const/4 v11, 0x1

    goto :goto_2

    :cond_a
    const/4 v11, 0x0

    :goto_2
    if-eqz v11, :cond_b

    iget-object v11, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v11}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v9, v10}, Lcom/ss/android/deviceregister/utils/c;->getGaid(Landroid/content/Context;J)Landroid/util/Pair;

    move-result-object v9

    goto :goto_3

    :cond_b
    iget-object v9, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v9}, Lcom/ss/android/deviceregister/core/e;->k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lcom/ss/android/deviceregister/i;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v9

    :goto_3
    if-eqz v9, :cond_e

    iget-object v10, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v10, :cond_c

    iget-object v10, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_c

    const/4 v10, 0x1

    goto :goto_4

    :cond_c
    const/4 v10, 0x0

    :goto_4
    const-string v11, "gaid_limited"

    if-eqz v10, :cond_d

    const/4 v10, 0x1

    goto :goto_5

    :cond_d
    const/4 v10, 0x0

    :goto_5
    invoke-virtual {v3, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "google_aid"

    iget-object v9, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v3, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_e
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_f

    const-string v9, "app_language"

    invoke-virtual {v3, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f
    invoke-static {v8}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "app_region"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_6

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_10
    :goto_6
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0, v3}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;Lorg/json/JSONObject;)V

    const-string/jumbo v0, "sdk_version"

    const-string v8, "2.16.0"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "sdk_flavor"

    const-string v8, "global"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "guest_mode"

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isTouristMode()Z

    move-result v8

    if-eqz v8, :cond_11

    const/4 v8, 0x1

    goto :goto_7

    :cond_11
    const/4 v8, 0x0

    :goto_7
    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/ss/android/deviceregister/base/e;->filterHeader(Lorg/json/JSONObject;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "magic_tag"

    const-string/jumbo v9, "ss_app_log"

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "header"

    invoke-virtual {v0, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "_gen_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v0, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->a(Z)Z

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->g()Ljava/lang/ThreadLocal;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v9}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/ss/android/deviceregister/core/e$a;->a(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->e()J

    move-result-wide v10

    cmp-long v3, v10, v5

    if-lez v3, :cond_12

    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v10, Lcom/bytedance/applog/monitor/c$c;->total_success:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->e()J

    move-result-wide v11

    sub-long v11, v8, v11

    invoke-static {v3, v10, v11, v12}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    invoke-static {v5, v6}, Lcom/ss/android/deviceregister/core/e;->a(J)J

    :cond_12
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->m(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b$a;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->n(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->n(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b;

    move-result-object v3

    iget-object v5, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v5}, Lcom/ss/android/deviceregister/core/e;->m(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b$a;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/ss/android/deviceregister/core/e$b;->unObserve(Lcom/ss/android/deviceregister/core/e$b$a;)V

    :cond_13
    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->register:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    sub-long/2addr v8, v1

    invoke-static {v3, v5, v8, v9}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    :cond_14
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->h()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :try_start_7
    invoke-static {v7}, Lcom/ss/android/deviceregister/core/e;->a(Z)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->h()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_8

    :catch_0
    move-exception v2

    :try_start_9
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_8
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    invoke-static {v4}, Lcom/ss/android/deviceregister/core/e;->b(Z)Z

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->g()Ljava/lang/ThreadLocal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    iget-object v0, v0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v1, v7, v0}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;ZZ)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_9

    :catchall_2
    move-exception v0

    :try_start_b
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_15
    :goto_9
    return-void
.end method

.method public run()V
    .locals 6

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "device_id"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Lcom/ss/android/deviceregister/core/e;->a(Lcom/ss/android/deviceregister/core/e;Z)V

    :goto_0
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e$a;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->c(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "throttle by applog/settings sThrottleByAppLogConfig="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " did="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v2}, Lcom/ss/android/deviceregister/core/e;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " iid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v2}, Lcom/ss/android/deviceregister/core/e;->getInstallId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/e;->c(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_1
    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e$a;->c()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v2}, Lcom/ss/android/deviceregister/core/e;->c(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_3

    :try_start_3
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->b()Z

    move-result v3
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v3, :cond_2

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :cond_2
    :try_start_5
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v3}, Lcom/ss/android/deviceregister/core/e;->c(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catch_1
    move-exception v0

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_3
    :goto_2
    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->b()Z

    move-result v0

    if-eqz v0, :cond_4

    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_3
    const-string v0, "DeviceRegisterThread finished"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void

    :cond_4
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    monitor-enter p0

    :try_start_8
    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e$a;->a()V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->d(Lcom/ss/android/deviceregister/core/e;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$a;->b:Lcom/ss/android/deviceregister/core/e;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->e(Lcom/ss/android/deviceregister/core/e;)I

    :cond_5
    monitor-exit p0

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method
