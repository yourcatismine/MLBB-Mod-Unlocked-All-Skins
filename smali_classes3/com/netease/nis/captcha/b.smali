.class public final enum Lcom/netease/nis/captcha/b;
.super Ljava/lang/Enum;
.source "CaptchaState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/netease/nis/captcha/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/netease/nis/captcha/b;

.field public static final enum b:Lcom/netease/nis/captcha/b;

.field public static final enum c:Lcom/netease/nis/captcha/b;

.field public static final enum d:Lcom/netease/nis/captcha/b;

.field private static final synthetic e:[Lcom/netease/nis/captcha/b;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/netease/nis/captcha/b;

    const-string v1, "INIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/netease/nis/captcha/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/netease/nis/captcha/b;->a:Lcom/netease/nis/captcha/b;

    new-instance v1, Lcom/netease/nis/captcha/b;

    const-string v3, "SHOW_LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/netease/nis/captcha/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/netease/nis/captcha/b;->b:Lcom/netease/nis/captcha/b;

    new-instance v3, Lcom/netease/nis/captcha/b;

    const-string v5, "SHOW_WEB"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/netease/nis/captcha/b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/netease/nis/captcha/b;->c:Lcom/netease/nis/captcha/b;

    new-instance v5, Lcom/netease/nis/captcha/b;

    const-string v7, "DISMISS"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/netease/nis/captcha/b;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/netease/nis/captcha/b;->d:Lcom/netease/nis/captcha/b;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/netease/nis/captcha/b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/netease/nis/captcha/b;->e:[Lcom/netease/nis/captcha/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/netease/nis/captcha/b;
    .locals 1

    const-class v0, Lcom/netease/nis/captcha/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/netease/nis/captcha/b;

    return-object p0
.end method

.method public static values()[Lcom/netease/nis/captcha/b;
    .locals 1

    sget-object v0, Lcom/netease/nis/captcha/b;->e:[Lcom/netease/nis/captcha/b;

    invoke-virtual {v0}, [Lcom/netease/nis/captcha/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/netease/nis/captcha/b;

    return-object v0
.end method
