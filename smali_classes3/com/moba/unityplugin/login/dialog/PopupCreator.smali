.class public Lcom/moba/unityplugin/login/dialog/PopupCreator;
.super Ljava/lang/Object;
.source "PopupCreator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;,
        Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;,
        Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;,
        Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PopupCreator"

.field private static volatile _autoIncId:I

.field private static popupImpl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field

.field private static popupTypeMiniStepEnd:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/moba/unityplugin/report/client_loginv2_data$ministep;",
            ">;"
        }
    .end annotation
.end field

.field private static popupTypeMiniStepStart:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/moba/unityplugin/report/client_loginv2_data$ministep;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetpopupImpl()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/BulltinFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/BulltinFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_OFFLINE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_NOT_AVAILABLE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->PRIVATE_POLICY:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/AgreementFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DISKFULL:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupImpl:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DIALOG_POPUP:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIANNOUNCEMENTStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIANNOUNCEMENT_FORCEStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_OFFLINE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUINETWORK_OFFLINEStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_NOT_AVAILABLE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUINETWORK_NOT_AVAILABLEStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->PRIVATE_POLICY:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIPRIVATE_POLICYStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DISKFULL:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIDISKFULLStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DIALOG_POPUP:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIDIALOG_POPUPStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIANNOUNCEMENTEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIANNOUNCEMENT_FORCEEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_OFFLINE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUINETWORK_OFFLINEEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_NOT_AVAILABLE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUINETWORK_NOT_AVAILABLEEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->PRIVATE_POLICY:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIPRIVATE_POLICYEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DISKFULL:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIDISKFULLEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->DIALOG_POPUP:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaUIDIALOG_POPUPEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 16

    move-object/from16 v10, p0

    const/4 v11, 0x0

    const-string v12, "PopupCreator"

    if-nez v10, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "create, activity is null"

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v11

    :cond_0
    sget v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->_autoIncId:I

    const/4 v13, 0x1

    add-int/lit8 v14, v0, 0x1

    sput v14, Lcom/moba/unityplugin/login/dialog/PopupCreator;->_autoIncId:I

    new-instance v15, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;

    move-object v0, v15

    move v1, v14

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p0

    invoke-direct/range {v0 .. v9}, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;-><init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v10, v15}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v11

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v13

    const/4 v1, 0x2

    aput-object p2, v0, v1

    const/4 v1, 0x3

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "create, id:%d, popupType:%d title:%s, popupButtonType:%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v14
.end method

.method public static create2(Landroid/app/Activity;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 14

    move-object v10, p0

    const/4 v11, 0x0

    const-string v12, "PopupCreator"

    if-nez v10, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "create, activity is null"

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v11

    :cond_0
    new-instance v13, Lcom/moba/unityplugin/login/dialog/PopupCreator$2;

    move-object v0, v13

    move v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object v9, p0

    invoke-direct/range {v0 .. v9}, Lcom/moba/unityplugin/login/dialog/PopupCreator$2;-><init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {p0, v13}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v11

    const/4 v1, 0x1

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object p3, v0, v1

    const/4 v1, 0x3

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "create2, id:%d, popupType:%d title:%s, popupButtonType:%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return p1
.end method

.method public static getMiniStepEnd(I)Lcom/moba/unityplugin/report/client_loginv2_data$ministep;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepEnd:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    return-object p0
.end method

.method public static getMiniStepStart(I)Lcom/moba/unityplugin/report/client_loginv2_data$ministep;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator;->popupTypeMiniStepStart:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    return-object p0
.end method
