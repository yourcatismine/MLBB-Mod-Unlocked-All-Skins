.class public Lcom/bytedance/apm/constant/n;
.super Ljava/lang/Object;
.source "ReportUrl.java"


# static fields
.field public static final AMERICA_DOMAIN_1:Ljava/lang/String; = "https://i.isnssdk.com"

.field public static final AMERICA_DOMAIN_2:Ljava/lang/String; = "https://mon.isnssdk.com"

.field public static final DEFAULT_EXCEPTION_UPLOAD_URL:Ljava/lang/String; = "https://i.isnssdk.com/monitor/collect/c/exception"

.field public static final DEFAULT_FILE_UPLOAD_URL:Ljava/lang/String; = "https://i.isnssdk.com/monitor/collect/c/logcollect"

.field public static final EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final FETCH_SETTING_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final REPORT_TRACING_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final REPORT_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SINGAPORE_DOMAIN_1:Ljava/lang/String; = "https://mon.byteoversea.com"

.field public static final SINGAPORE_DOMAIN_2:Ljava/lang/String; = "https://i.sgsnssdk.com"

.field public static final SNG_EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SNG_FETCH_SETTING_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SNG_NORMAL_LOG_REPORT_URL_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->FETCH_SETTING_LIST:Ljava/util/List;

    const-string v1, "https://i.isnssdk.com/monitor/appmonitor/v4/settings"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://mon.isnssdk.com/monitor/appmonitor/v4/settings"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->SNG_FETCH_SETTING_URL_LIST:Ljava/util/List;

    const-string v1, "https://mon.byteoversea.com/monitor/appmonitor/v4/settings"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://i.sgsnssdk.com/monitor/appmonitor/v4/settings"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->REPORT_URL_LIST:Ljava/util/List;

    const-string v1, "https://i.isnssdk.com/monitor/collect/batch/"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://mon.isnssdk.com/monitor/collect/batch/"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->REPORT_TRACING_URL_LIST:Ljava/util/List;

    const-string v1, "https://i.isnssdk.com/monitor/collect/c/trace_collect"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->SNG_NORMAL_LOG_REPORT_URL_LIST:Ljava/util/List;

    const-string v1, "https://mon.byteoversea.com/monitor/collect/batch/"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://i.sgsnssdk.com/monitor/collect/batch/"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;

    const-string v1, "https://i.isnssdk.com/monitor/collect/c/exception"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://mon.isnssdk.com/monitor/collect/c/exception"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm/constant/n;->SNG_EXCEPTION_UPLOAD_URL_LIST:Ljava/util/List;

    const-string v1, "https://mon.byteoversea.com/monitor/collect/c/exception"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://i.sgsnssdk.com/monitor/collect/c/exception"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
