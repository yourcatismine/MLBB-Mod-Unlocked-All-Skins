.class public final enum Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;
.super Ljava/lang/Enum;
.source "PLTransitionType.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum CIRCLE_CROP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum FADE:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum FADE_COLOR_BLACK:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum FADE_COLOR_WHITE:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum SLIDE_IN_FROM_BOTTOM:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum SLIDE_IN_FROM_LEFT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum SLIDE_IN_FROM_RIGHT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum SLIDE_IN_FROM_TOP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum WIPE_FROM_BOTTOM:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum WIPE_FROM_LEFT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum WIPE_FROM_RIGHT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public static final enum WIPE_FROM_TOP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;


# instance fields
.field public mode:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v2, "FADE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->FADE:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v4, "SLIDE_IN_FROM_LEFT"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->SLIDE_IN_FROM_LEFT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v4, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v6, "SLIDE_IN_FROM_RIGHT"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v2, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->SLIDE_IN_FROM_RIGHT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v4, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v6, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v8, "SLIDE_IN_FROM_TOP"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v4, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->SLIDE_IN_FROM_TOP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v6, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v8, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v10, "SLIDE_IN_FROM_BOTTOM"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v6, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->SLIDE_IN_FROM_BOTTOM:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v8, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v10, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v12, "WIPE_FROM_LEFT"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v8, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->WIPE_FROM_LEFT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v10, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v12, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v14, "WIPE_FROM_RIGHT"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v10, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->WIPE_FROM_RIGHT:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v12, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v14, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v15, "WIPE_FROM_TOP"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v12, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->WIPE_FROM_TOP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v14, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v15, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v13, "WIPE_FROM_BOTTOM"

    const/16 v11, 0x8

    invoke-direct {v14, v13, v11, v15}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v14, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->WIPE_FROM_BOTTOM:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v13, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v15, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v11, "CIRCLE_CROP"

    const/16 v9, 0x9

    invoke-direct {v13, v11, v9, v15}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v13, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->CIRCLE_CROP:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v11, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v15, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v9, "FADE_COLOR_BLACK"

    const/16 v7, 0xa

    invoke-direct {v11, v9, v7, v15}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v11, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->FADE_COLOR_BLACK:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    new-instance v9, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    sget-object v15, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;->b:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    const-string v7, "FADE_COLOR_WHITE"

    const/16 v5, 0xb

    invoke-direct {v9, v7, v5, v15}, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;-><init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V

    sput-object v9, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->FADE_COLOR_WHITE:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    const/16 v7, 0xc

    new-array v7, v7, [Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    aput-object v0, v7, v3

    const/4 v0, 0x1

    aput-object v1, v7, v0

    const/4 v0, 0x2

    aput-object v2, v7, v0

    const/4 v0, 0x3

    aput-object v4, v7, v0

    const/4 v0, 0x4

    aput-object v6, v7, v0

    const/4 v0, 0x5

    aput-object v8, v7, v0

    const/4 v0, 0x6

    aput-object v10, v7, v0

    const/4 v0, 0x7

    aput-object v12, v7, v0

    const/16 v0, 0x8

    aput-object v14, v7, v0

    const/16 v0, 0x9

    aput-object v13, v7, v0

    const/16 v0, 0xa

    aput-object v11, v7, v0

    aput-object v9, v7, v5

    sput-object v7, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->mode:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType$a;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-object v0
.end method
