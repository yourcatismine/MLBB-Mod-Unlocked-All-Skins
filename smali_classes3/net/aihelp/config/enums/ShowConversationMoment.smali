.class public final enum Lnet/aihelp/config/enums/ShowConversationMoment;
.super Ljava/lang/Enum;
.source "ShowConversationMoment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/aihelp/config/enums/ShowConversationMoment;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/aihelp/config/enums/ShowConversationMoment;

.field public static final enum AFTER_MARKING_UNHELPFUL:Lnet/aihelp/config/enums/ShowConversationMoment;

.field public static final enum ALWAYS:Lnet/aihelp/config/enums/ShowConversationMoment;

.field public static final enum NEVER:Lnet/aihelp/config/enums/ShowConversationMoment;

.field public static final enum ONLY_IN_ANSWER_PAGE:Lnet/aihelp/config/enums/ShowConversationMoment;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lnet/aihelp/config/enums/ShowConversationMoment;

    const/16 v1, 0x3e9

    const-string v2, "NEVER"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lnet/aihelp/config/enums/ShowConversationMoment;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lnet/aihelp/config/enums/ShowConversationMoment;->NEVER:Lnet/aihelp/config/enums/ShowConversationMoment;

    new-instance v1, Lnet/aihelp/config/enums/ShowConversationMoment;

    const/16 v2, 0x3ea

    const-string v4, "ALWAYS"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lnet/aihelp/config/enums/ShowConversationMoment;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lnet/aihelp/config/enums/ShowConversationMoment;->ALWAYS:Lnet/aihelp/config/enums/ShowConversationMoment;

    new-instance v2, Lnet/aihelp/config/enums/ShowConversationMoment;

    const/16 v4, 0x3eb

    const-string v6, "ONLY_IN_ANSWER_PAGE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lnet/aihelp/config/enums/ShowConversationMoment;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lnet/aihelp/config/enums/ShowConversationMoment;->ONLY_IN_ANSWER_PAGE:Lnet/aihelp/config/enums/ShowConversationMoment;

    new-instance v4, Lnet/aihelp/config/enums/ShowConversationMoment;

    const/16 v6, 0x3ec

    const-string v8, "AFTER_MARKING_UNHELPFUL"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lnet/aihelp/config/enums/ShowConversationMoment;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lnet/aihelp/config/enums/ShowConversationMoment;->AFTER_MARKING_UNHELPFUL:Lnet/aihelp/config/enums/ShowConversationMoment;

    const/4 v6, 0x4

    new-array v6, v6, [Lnet/aihelp/config/enums/ShowConversationMoment;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lnet/aihelp/config/enums/ShowConversationMoment;->$VALUES:[Lnet/aihelp/config/enums/ShowConversationMoment;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lnet/aihelp/config/enums/ShowConversationMoment;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/aihelp/config/enums/ShowConversationMoment;
    .locals 1

    const-class v0, Lnet/aihelp/config/enums/ShowConversationMoment;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/aihelp/config/enums/ShowConversationMoment;

    return-object p0
.end method

.method public static values()[Lnet/aihelp/config/enums/ShowConversationMoment;
    .locals 1

    sget-object v0, Lnet/aihelp/config/enums/ShowConversationMoment;->$VALUES:[Lnet/aihelp/config/enums/ShowConversationMoment;

    invoke-virtual {v0}, [Lnet/aihelp/config/enums/ShowConversationMoment;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/aihelp/config/enums/ShowConversationMoment;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lnet/aihelp/config/enums/ShowConversationMoment;->value:I

    return v0
.end method
