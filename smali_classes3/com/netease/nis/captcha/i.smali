.class public Lcom/netease/nis/captcha/i;
.super Ljava/lang/Object;
.source "StatisticsUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/netease/nis/captcha/i$b;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/netease/nis/captcha/i;


# instance fields
.field private final b:Lcom/netease/nis/captcha/i$b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/netease/nis/captcha/i$b;

    invoke-direct {v0}, Lcom/netease/nis/captcha/i$b;-><init>()V

    iput-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&bid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&nts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&tt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&os="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&dataVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v1, v1, Lcom/netease/nis/captcha/i$b;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&name=&value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b$a;->a:Ljava/lang/String;

    const-string v3, "errType"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b$a;->b:Ljava/lang/String;

    const-string/jumbo v3, "target"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b$a;->c:Ljava/lang/String;

    const-string v3, "msg"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    iget v2, v2, Lcom/netease/nis/captcha/i$b$a;->d:I

    const-string/jumbo v3, "status"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->g:Ljava/lang/String;

    const-string v3, "m"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object v2, v2, Lcom/netease/nis/captcha/i$b;->h:Ljava/lang/String;

    const-string v3, "os"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "utf-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    const-string v1, "3.5.9.1"

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->e:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->c:Ljava/lang/String;

    iget-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->g:Ljava/lang/String;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->h:Ljava/lang/String;

    return-void
.end method

.method public static c()Lcom/netease/nis/captcha/i;
    .locals 2

    sget-object v0, Lcom/netease/nis/captcha/i;->a:Lcom/netease/nis/captcha/i;

    if-nez v0, :cond_1

    const-class v0, Lcom/netease/nis/captcha/i;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/netease/nis/captcha/i;->a:Lcom/netease/nis/captcha/i;

    if-nez v1, :cond_0

    new-instance v1, Lcom/netease/nis/captcha/i;

    invoke-direct {v1}, Lcom/netease/nis/captcha/i;-><init>()V

    sput-object v1, Lcom/netease/nis/captcha/i;->a:Lcom/netease/nis/captcha/i;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/netease/nis/captcha/i;->a:Lcom/netease/nis/captcha/i;

    return-object v0
.end method


# virtual methods
.method public a(J)V
    .locals 2

    invoke-direct {p0}, Lcom/netease/nis/captcha/i;->b()V

    iget-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    const-string v1, "clientPerf"

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->f:Ljava/lang/String;

    iget-object v0, v0, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/netease/nis/captcha/i$b$a;->e:Ljava/lang/String;

    iget-object p1, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iget-object p1, p1, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    const-string p2, ""

    iput-object p2, p1, Lcom/netease/nis/captcha/i$b$a;->a:Ljava/lang/String;

    iput-object p2, p1, Lcom/netease/nis/captcha/i$b$a;->b:Ljava/lang/String;

    const-string/jumbo p2, "\u9a8c\u8bc1\u7801\u8d44\u6e90\u52a0\u8f7d\u5b8c\u6210"

    iput-object p2, p1, Lcom/netease/nis/captcha/i$b$a;->c:Ljava/lang/String;

    const/16 p2, 0xc8

    iput p2, p1, Lcom/netease/nis/captcha/i$b$a;->d:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    iput-object p1, v0, Lcom/netease/nis/captcha/i$b;->b:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    invoke-direct {p0}, Lcom/netease/nis/captcha/i;->b()V

    iget-object v0, p0, Lcom/netease/nis/captcha/i;->b:Lcom/netease/nis/captcha/i$b;

    const-string/jumbo v1, "resourceError"

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b;->f:Ljava/lang/String;

    iget-object v0, v0, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    const-string v1, "REQUEST_SCRIPT_ERROR"

    iput-object v1, v0, Lcom/netease/nis/captcha/i$b$a;->a:Ljava/lang/String;

    iput-object p1, v0, Lcom/netease/nis/captcha/i$b$a;->b:Ljava/lang/String;

    iput-object p2, v0, Lcom/netease/nis/captcha/i$b$a;->c:Ljava/lang/String;

    iput p3, v0, Lcom/netease/nis/captcha/i$b$a;->d:I

    const-string p1, ""

    iput-object p1, v0, Lcom/netease/nis/captcha/i$b$a;->e:Ljava/lang/String;

    return-void
.end method

.method public d()V
    .locals 3

    const-string v0, "https://da.dun.163.com/sn.gif?d="

    sget-boolean v1, Lcom/netease/nis/captcha/Captcha;->isAllowedUploadInfo:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/netease/nis/captcha/i;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "utf-8"

    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/netease/nis/captcha/i$a;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/i$a;-><init>(Lcom/netease/nis/captcha/i;)V

    invoke-static {v0, v1}, Lcom/netease/nis/captcha/f;->a(Ljava/lang/String;Lcom/netease/nis/captcha/f$b;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
