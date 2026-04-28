.class public final enum Lcom/bytedance/crash/CrashType;
.super Ljava/lang/Enum;
.source "CrashType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/crash/CrashType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/crash/CrashType;

.field public static final enum ALL:Lcom/bytedance/crash/CrashType;

.field public static final enum ANR:Lcom/bytedance/crash/CrashType;

.field public static final enum ASAN:Lcom/bytedance/crash/CrashType;

.field public static final enum BLOCK:Lcom/bytedance/crash/CrashType;

.field public static final enum CJAVA:Lcom/bytedance/crash/CrashType;

.field public static final enum CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

.field public static final enum CUSTOM_NATIVE:Lcom/bytedance/crash/CrashType;

.field public static final enum DART:Lcom/bytedance/crash/CrashType;

.field public static final enum ENSURE:Lcom/bytedance/crash/CrashType;

.field public static final enum EVENT:Lcom/bytedance/crash/CrashType;

.field public static final enum GAME:Lcom/bytedance/crash/CrashType;

.field public static final enum JAVA:Lcom/bytedance/crash/CrashType;

.field public static final enum LAUNCH:Lcom/bytedance/crash/CrashType;

.field public static final enum NATIVE:Lcom/bytedance/crash/CrashType;

.field public static final enum OOM:Lcom/bytedance/crash/CrashType;

.field public static final enum TSAN:Lcom/bytedance/crash/CrashType;


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v0, Lcom/bytedance/crash/CrashType;

    const-string v1, "launch"

    const-string v2, "LAUNCH"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    new-instance v1, Lcom/bytedance/crash/CrashType;

    const-string v2, "java"

    const-string v4, "JAVA"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    new-instance v2, Lcom/bytedance/crash/CrashType;

    const-string v4, "native"

    const-string v6, "NATIVE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    new-instance v4, Lcom/bytedance/crash/CrashType;

    const-string v6, "asan"

    const-string v8, "ASAN"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/bytedance/crash/CrashType;->ASAN:Lcom/bytedance/crash/CrashType;

    new-instance v6, Lcom/bytedance/crash/CrashType;

    const-string v8, "tsan"

    const-string v10, "TSAN"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/bytedance/crash/CrashType;->TSAN:Lcom/bytedance/crash/CrashType;

    new-instance v8, Lcom/bytedance/crash/CrashType;

    const-string v10, "anr"

    const-string v12, "ANR"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    new-instance v10, Lcom/bytedance/crash/CrashType;

    const-string v12, "block"

    const-string v14, "BLOCK"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcom/bytedance/crash/CrashType;->BLOCK:Lcom/bytedance/crash/CrashType;

    new-instance v12, Lcom/bytedance/crash/CrashType;

    const-string v14, "ensure"

    const-string v15, "ENSURE"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcom/bytedance/crash/CrashType;->ENSURE:Lcom/bytedance/crash/CrashType;

    new-instance v14, Lcom/bytedance/crash/CrashType;

    const-string v15, "dart"

    const-string v13, "DART"

    const/16 v11, 0x8

    invoke-direct {v14, v13, v11, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v14, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    new-instance v13, Lcom/bytedance/crash/CrashType;

    const-string v15, "game"

    const-string v11, "GAME"

    const/16 v9, 0x9

    invoke-direct {v13, v11, v9, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v13, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    new-instance v11, Lcom/bytedance/crash/CrashType;

    const-string v15, "custom_java"

    const-string v9, "CUSTOM_JAVA"

    const/16 v7, 0xa

    invoke-direct {v11, v9, v7, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v11, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    new-instance v9, Lcom/bytedance/crash/CrashType;

    const-string v15, "oom"

    const-string v7, "OOM"

    const/16 v5, 0xb

    invoke-direct {v9, v7, v5, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v9, Lcom/bytedance/crash/CrashType;->OOM:Lcom/bytedance/crash/CrashType;

    new-instance v7, Lcom/bytedance/crash/CrashType;

    const-string v15, "cjava"

    const-string v5, "CJAVA"

    const/16 v3, 0xc

    invoke-direct {v7, v5, v3, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcom/bytedance/crash/CrashType;->CJAVA:Lcom/bytedance/crash/CrashType;

    new-instance v5, Lcom/bytedance/crash/CrashType;

    const-string v15, "custom_native"

    const-string v3, "CUSTOM_NATIVE"

    move-object/from16 v16, v7

    const/16 v7, 0xd

    invoke-direct {v5, v3, v7, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcom/bytedance/crash/CrashType;->CUSTOM_NATIVE:Lcom/bytedance/crash/CrashType;

    new-instance v3, Lcom/bytedance/crash/CrashType;

    const-string v15, "event"

    const-string v7, "EVENT"

    move-object/from16 v17, v5

    const/16 v5, 0xe

    invoke-direct {v3, v7, v5, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/bytedance/crash/CrashType;->EVENT:Lcom/bytedance/crash/CrashType;

    new-instance v7, Lcom/bytedance/crash/CrashType;

    const-string v15, "all"

    const-string v5, "ALL"

    move-object/from16 v18, v3

    const/16 v3, 0xf

    invoke-direct {v7, v5, v3, v15}, Lcom/bytedance/crash/CrashType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    const/16 v5, 0x10

    new-array v5, v5, [Lcom/bytedance/crash/CrashType;

    const/4 v15, 0x0

    aput-object v0, v5, v15

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v4, v5, v0

    const/4 v0, 0x4

    aput-object v6, v5, v0

    const/4 v0, 0x5

    aput-object v8, v5, v0

    const/4 v0, 0x6

    aput-object v10, v5, v0

    const/4 v0, 0x7

    aput-object v12, v5, v0

    const/16 v0, 0x8

    aput-object v14, v5, v0

    const/16 v0, 0x9

    aput-object v13, v5, v0

    const/16 v0, 0xa

    aput-object v11, v5, v0

    const/16 v0, 0xb

    aput-object v9, v5, v0

    const/16 v0, 0xc

    aput-object v16, v5, v0

    const/16 v0, 0xd

    aput-object v17, v5, v0

    const/16 v0, 0xe

    aput-object v18, v5, v0

    aput-object v7, v5, v3

    sput-object v5, Lcom/bytedance/crash/CrashType;->$VALUES:[Lcom/bytedance/crash/CrashType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/bytedance/crash/CrashType;->mName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/crash/CrashType;
    .locals 1

    const-class v0, Lcom/bytedance/crash/CrashType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/CrashType;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/crash/CrashType;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/CrashType;->$VALUES:[Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0}, [Lcom/bytedance/crash/CrashType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/crash/CrashType;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/CrashType;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
