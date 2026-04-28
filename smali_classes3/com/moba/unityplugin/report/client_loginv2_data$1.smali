.class Lcom/moba/unityplugin/report/client_loginv2_data$1;
.super Ljava/lang/Object;
.source "client_loginv2_data.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$miniStepId:I

.field final synthetic val$miniStepName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$miniStepName:Ljava/lang/String;

    iput p3, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$miniStepId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$activity:Landroid/app/Activity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-virtual {v1}, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-virtual {v2}, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->ordinal()I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$miniStepName:Ljava/lang/String;

    iget v4, p0, Lcom/moba/unityplugin/report/client_loginv2_data$1;->val$miniStepId:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->-$$Nest$smreportMiniStep(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method
