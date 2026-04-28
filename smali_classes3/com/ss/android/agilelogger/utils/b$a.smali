.class public final enum Lcom/ss/android/agilelogger/utils/b$a;
.super Ljava/lang/Enum;
.source "FormatUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/agilelogger/utils/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/android/agilelogger/utils/b$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BORDER:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum INTENT:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum JSON:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum MSG:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum STACKTRACE_STR:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum THREAD:Lcom/ss/android/agilelogger/utils/b$a;

.field public static final enum THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

.field private static final synthetic a:[Lcom/ss/android/agilelogger/utils/b$a;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v1, "MSG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ss/android/agilelogger/utils/b$a;->MSG:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v1, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v3, "JSON"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v3, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v5, "BUNDLE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v5, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v7, "INTENT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v7, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v9, "THROWABLE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v9, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v11, "BORDER"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v11, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v13, "STACKTRACE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v13, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v15, "THREAD"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v15, Lcom/ss/android/agilelogger/utils/b$a;

    const-string v14, "STACKTRACE_STR"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/ss/android/agilelogger/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE_STR:Lcom/ss/android/agilelogger/utils/b$a;

    const/16 v14, 0x9

    new-array v14, v14, [Lcom/ss/android/agilelogger/utils/b$a;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    sput-object v14, Lcom/ss/android/agilelogger/utils/b$a;->a:[Lcom/ss/android/agilelogger/utils/b$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/android/agilelogger/utils/b$a;
    .locals 1

    const-class v0, Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/utils/b$a;

    return-object p0
.end method

.method public static values()[Lcom/ss/android/agilelogger/utils/b$a;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->a:[Lcom/ss/android/agilelogger/utils/b$a;

    invoke-virtual {v0}, [Lcom/ss/android/agilelogger/utils/b$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/android/agilelogger/utils/b$a;

    return-object v0
.end method
