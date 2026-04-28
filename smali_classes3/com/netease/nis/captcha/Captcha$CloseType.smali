.class public final enum Lcom/netease/nis/captcha/Captcha$CloseType;
.super Ljava/lang/Enum;
.source "Captcha.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/netease/nis/captcha/Captcha;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CloseType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/netease/nis/captcha/Captcha$CloseType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/netease/nis/captcha/Captcha$CloseType;

.field public static final enum TIP_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

.field public static final enum UNDEFINE_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

.field public static final enum USER_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

.field public static final enum VALIDATE_QUICK_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

.field public static final enum VERIFY_SUCCESS_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/netease/nis/captcha/Captcha$CloseType;

    const-string v1, "UNDEFINE_CLOSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/netease/nis/captcha/Captcha$CloseType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/netease/nis/captcha/Captcha$CloseType;->UNDEFINE_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    new-instance v1, Lcom/netease/nis/captcha/Captcha$CloseType;

    const-string v3, "USER_CLOSE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/netease/nis/captcha/Captcha$CloseType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/netease/nis/captcha/Captcha$CloseType;->USER_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    new-instance v3, Lcom/netease/nis/captcha/Captcha$CloseType;

    const-string v5, "VERIFY_SUCCESS_CLOSE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/netease/nis/captcha/Captcha$CloseType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/netease/nis/captcha/Captcha$CloseType;->VERIFY_SUCCESS_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    new-instance v5, Lcom/netease/nis/captcha/Captcha$CloseType;

    const-string v7, "TIP_CLOSE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/netease/nis/captcha/Captcha$CloseType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/netease/nis/captcha/Captcha$CloseType;->TIP_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    new-instance v7, Lcom/netease/nis/captcha/Captcha$CloseType;

    const-string v9, "VALIDATE_QUICK_CLOSE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/netease/nis/captcha/Captcha$CloseType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/netease/nis/captcha/Captcha$CloseType;->VALIDATE_QUICK_CLOSE:Lcom/netease/nis/captcha/Captcha$CloseType;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/netease/nis/captcha/Captcha$CloseType;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/netease/nis/captcha/Captcha$CloseType;->$VALUES:[Lcom/netease/nis/captcha/Captcha$CloseType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/netease/nis/captcha/Captcha$CloseType;
    .locals 1

    const-class v0, Lcom/netease/nis/captcha/Captcha$CloseType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/netease/nis/captcha/Captcha$CloseType;

    return-object p0
.end method

.method public static values()[Lcom/netease/nis/captcha/Captcha$CloseType;
    .locals 1

    sget-object v0, Lcom/netease/nis/captcha/Captcha$CloseType;->$VALUES:[Lcom/netease/nis/captcha/Captcha$CloseType;

    invoke-virtual {v0}, [Lcom/netease/nis/captcha/Captcha$CloseType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/netease/nis/captcha/Captcha$CloseType;

    return-object v0
.end method
