.class public Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;
.super Ljava/lang/Object;
.source "GEN_JNI.java"


# static fields
.field public static final REQUIRE_MOCK:Z

.field public static final TESTING_ENABLED:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_createGameSdkContextAdapter(J)J
    .locals 0

    invoke-static {p0, p1}, LGJ/GN;->M0vydn3L(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_createGameSdkContextConfig(ZLjava/lang/String;I)J
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->MQC5YI1R(ZLjava/lang/String;I)J

    move-result-wide p0

    return-wide p0
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_destroy(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->MDzrKKNH(JLjava/lang/Object;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_initRequestContextOnInitThread(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->MwDCFGES(JLjava/lang/Object;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_reportNetDiagnosisUserLog(JLjava/lang/Object;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, LGJ/GN;->Mn22A8C3(JLjava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_setGetDomainDefaultJSON(JLjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->M3D3GPdH(JLjava/lang/String;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkContext_setMinLogLevel(I)I
    .locals 0

    invoke-static {p0}, LGJ/GN;->MMNMnD4P(I)I

    move-result p0

    return p0
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkLibraryLoader_gameSdkInitOnInitThread()V
    .locals 0

    invoke-static {}, LGJ/GN;->MaOxCSdb()V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_createRequestAdapter(Ljava/lang/Object;JI[Ljava/lang/String;III)J
    .locals 0

    invoke-static/range {p0 .. p7}, LGJ/GN;->MQEZkfcW(Ljava/lang/Object;JI[Ljava/lang/String;III)J

    move-result-wide p0

    return-wide p0
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_destroy(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->MMfGYFl9(JLjava/lang/Object;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_doExtraCommand(JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, LGJ/GN;->MLDVOapF(JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_start(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->M86BNUmV(JLjava/lang/Object;)V

    return-void
.end method

.method public static com_ttnet_gsdk_net_impl_GameSdkUrlRequestBridge_notifyUrlRequestBridgeComplete(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, LGJ/GN;->M5Abgwd0(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_ApplicationStatus_onApplicationStateChange(I)V
    .locals 0

    invoke-static {p0}, LGJ/GN;->MBXnYQ87(I)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_PowerMonitor_onBatteryChargingChanged()V
    .locals 0

    invoke-static {}, LGJ/GN;->MVjPY0na()V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_PowerMonitor_onInstantResume()V
    .locals 0

    invoke-static {}, LGJ/GN;->MEBVb2Jr()V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_PowerMonitor_onInstantSuspend()V
    .locals 0

    invoke-static {}, LGJ/GN;->MT_71ZX6()V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_PowerMonitor_onResume()V
    .locals 0

    invoke-static {}, LGJ/GN;->MFhejmnK()V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_PowerMonitor_onSuspend()V
    .locals 0

    invoke-static {}, LGJ/GN;->MWxI9u5U()V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_task_PostTask_postDelayedTask(IZZB[BLjava/lang/Object;J)V
    .locals 0

    invoke-static/range {p0 .. p7}, LGJ/GN;->Mds9s_8v(IZZB[BLjava/lang/Object;J)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_task_TaskRunnerImpl_belongsToCurrentThread(J)Z
    .locals 0

    invoke-static {p0, p1}, LGJ/GN;->MmRnwhVD(J)Z

    move-result p0

    return p0
.end method

.method public static com_ttnet_gsdk_org_chromium_base_task_TaskRunnerImpl_destroy(J)V
    .locals 0

    invoke-static {p0, p1}, LGJ/GN;->Mdynhi05(J)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_base_task_TaskRunnerImpl_init(IIZZB[B)J
    .locals 0

    invoke-static/range {p0 .. p5}, LGJ/GN;->MFnsGL9N(IIZZB[B)J

    move-result-wide p0

    return-wide p0
.end method

.method public static com_ttnet_gsdk_org_chromium_base_task_TaskRunnerImpl_postDelayedTask(JLjava/lang/Object;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, LGJ/GN;->MLN49VCa(JLjava/lang/Object;J)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_AndroidNetworkLibrary_onCellularAlwaysUp(Z)V
    .locals 0

    invoke-static {p0}, LGJ/GN;->MFOhoPQA(Z)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyConnectionTypeChanged(JLjava/lang/Object;IJ)V
    .locals 0

    invoke-static/range {p0 .. p5}, LGJ/GN;->Mr_UA17Y(JLjava/lang/Object;IJ)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyMaxBandwidthChanged(JLjava/lang/Object;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, LGJ/GN;->M8dhAc$A(JLjava/lang/Object;I)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkConnect(JLjava/lang/Object;JIZ)V
    .locals 0

    invoke-static/range {p0 .. p6}, LGJ/GN;->M_6bGapn(JLjava/lang/Object;JIZ)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkDisconnect(JLjava/lang/Object;JZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, LGJ/GN;->MIs14Q8d(JLjava/lang/Object;JZ)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkSoonToDisconnect(JLjava/lang/Object;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, LGJ/GN;->M86WTiFo(JLjava/lang/Object;J)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyPurgeActiveNetworkList(JLjava/lang/Object;[J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, LGJ/GN;->M6YbgXvI(JLjava/lang/Object;[J)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_ProxyChangeListener_proxySettingsChanged(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, LGJ/GN;->MPF3Q4KN(JLjava/lang/Object;)V

    return-void
.end method

.method public static com_ttnet_gsdk_org_chromium_net_ProxyChangeListener_proxySettingsChangedTo(JLjava/lang/Object;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p6}, LGJ/GN;->M6AhC9fN(JLjava/lang/Object;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
