.class public Lcom/bytedance/crash/runtime/a;
.super Ljava/lang/Object;
.source "AllDefaultUrls.java"


# static fields
.field static final a:Ljava/lang/String; = "/monitor/collect/c/rapheal_file_collect"

.field static final b:Ljava/lang/String; = "/monitor/collect/c/core_dump_collect"

.field static final c:Ljava/lang/String; = ""

.field static final d:Ljava/lang/String; = "/monitor/collect/c/exception"

.field static final e:Ljava/lang/String; = "/monitor/collect/"

.field static final f:Ljava/lang/String; = "/monitor/collect/c/exception/dump_collection"

.field static final g:Ljava/lang/String; = "/monitor/collect/c/crash"

.field static final h:Ljava/lang/String; = "/monitor/collect/c/native_bin_crash"

.field static final i:Ljava/lang/String; = "/monitor/collect/c/logcollect"

.field static final j:Ljava/lang/String; = "/monitor/collect/c/native_bin_crash"

.field static final k:Ljava/lang/String; = "/monitor/appmonitor/v3/settings"

.field static l:Ljava/lang/String; = "https://mon-va.tiktokv.com"

.field static final m:Ljava/lang/String; = "/monitor/collect/c/custom_exception/zip"

.field static final n:Ljava/lang/String; = "/monitor/collect/quota_status"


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

.method public static a(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "setDomainName: same domain"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v0, :cond_4

    const-string p0, "setDomainName: check valid fail"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setDomainName:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    sput-object p0, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    return-void

    :cond_5
    :goto_2
    const-string p0, "setDomainName: invalid param"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void
.end method
