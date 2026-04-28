.class public final enum Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
.super Ljava/lang/Enum;
.source "DynamicSOLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/DynamicSOLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VerifyResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kFailed:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kFileMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kInvalid:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kMD5Miss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field public static final enum kXMLMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;


# direct methods
.method private static synthetic $values()[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
    .locals 3

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kInvalid:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFailed:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFileMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kXMLMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kMD5Miss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kInvalid"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kInvalid:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kSucceeded"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kFailed"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFailed:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kFileMiss"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFileMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kXMLMiss"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kXMLMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    new-instance v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    const-string v1, "kMD5Miss"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kMD5Miss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->$values()[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->$VALUES:[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
    .locals 1

    const-class v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    return-object p0
.end method

.method public static values()[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->$VALUES:[Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    invoke-virtual {v0}, [Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    return-object v0
.end method
