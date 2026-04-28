.class Lcom/moba/unityplugin/report/client_loginv2_data$2;
.super Ljava/lang/Object;
.source "client_loginv2_data.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$main:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

.field final synthetic val$mini:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$main:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    iput-object p3, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$mini:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$main:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-virtual {v1}, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->name()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$main:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-virtual {v2}, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->ordinal()I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$mini:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {v3}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->name()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/report/client_loginv2_data$2;->val$mini:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {v4}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result v4

    invoke-static {v0, v1, v2, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->-$$Nest$smreportMiniStep(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method
