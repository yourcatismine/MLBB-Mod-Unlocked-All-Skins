.class public Lcom/bytedance/apm/alog/b;
.super Ljava/lang/Object;
.source "AlogMonitor.java"


# static fields
.field public static final ALOG_RESULT:Ljava/lang/String; = "success"

.field public static final ALOG_RESULT_CODE:Ljava/lang/String; = "code"

.field public static final ALOG_RESULT_CODE_CONTEXT:I = 0x0

.field public static final ALOG_RESULT_CODE_FILE_NULL:I = 0x2

.field public static final ALOG_RESULT_CODE_IO_FAIL:I = 0x8

.field public static final ALOG_RESULT_CODE_JSON_FAIL:I = 0x7

.field public static final ALOG_RESULT_CODE_NET_FAIL:I = 0x6

.field public static final ALOG_RESULT_CODE_NOT_ALLOW_ALOG:I = 0x9

.field public static final ALOG_RESULT_CODE_NO_ALOG:I = 0x4

.field public static final ALOG_RESULT_CODE_NO_CONFIG_FILE:I = 0x1

.field public static final ALOG_RESULT_CODE_NO_FLUSH:I = 0x3

.field public static final ALOG_RESULT_CODE_NO_PARAM:I = 0x5

.field public static final ALOG_RESULT_CODE_SUCCESS:I = -0x1

.field public static final ALOG_RESULT_EXCEPTION:Ljava/lang/String; = "exception"

.field public static final ALOG_RESULT_EXCEPTION_OBJECT:Ljava/lang/String; = "exception_object"

.field public static final ALOG_RESULT_INFO:Ljava/lang/String; = "info"

.field public static final ALOG_UPLOAD:Ljava/lang/String; = "AlogUploadTag"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 1

    if-nez p3, :cond_0

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    :try_start_0
    const-string v0, "success"

    invoke-virtual {p3, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p0, "code"

    invoke-virtual {p3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz p2, :cond_1

    const-string p0, "exception"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/bytedance/apm/util/ag;->getStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "exception_object"

    invoke-virtual {p3, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-object p3
.end method

.method public static log(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static log(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    const/4 p1, 0x1

    aput-object p0, v0, p1

    const-string p0, "AlogUploadTag"

    invoke-static {p0, v0}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-void
.end method
