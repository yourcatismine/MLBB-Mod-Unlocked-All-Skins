.class public Lcom/bytedance/apm/util/r;
.super Ljava/lang/Object;
.source "NetTypeUtils.java"


# static fields
.field public static final DEBUG_MOBILE:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;
    .locals 2

    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_1

    sget-object p0, Lcom/bytedance/common/utility/l$b;->WIFI:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_1
    if-nez v0, :cond_2

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result p0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    goto :goto_0

    :pswitch_1
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE_4G:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE_3G:Lcom/bytedance/common/utility/l$b;

    :goto_0
    return-object p0

    :cond_2
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_3
    :goto_1
    sget-object p0, Lcom/bytedance/common/utility/l$b;->NONE:Lcom/bytedance/common/utility/l$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method
